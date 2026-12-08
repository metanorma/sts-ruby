# frozen_string_literal: true

require "moxml"

# The attributes the NISO STS 1.2 Extended MathML 3 XSD allows on each
# element, read from the vendored schema source with attributeGroup
# references followed and prefixes kept (xlink:href, xml:base); and the
# attributes the Sts::NisoSts models map, per class. The parity spec
# compares the two.
module NisoStsXsdIndex
  SCHEMA_DIR = File.expand_path(
    "../../reference-docs/NISO-STS-extended-1-2-MathML3-XSD", __dir__
  )
  ELEMENTS_XSD = File.join(
    SCHEMA_DIR, "NISO-STS-extended-1-mathml3-elements.xsd"
  )
  TBX_XSD = File.join(SCHEMA_DIR, "standard-modules", "module-tbx.xsd")
  PREFIX = /\A.*:/
  # The particles a child element declaration may sit under.
  XSD_PARTICLES = %w(sequence choice all group complexContent extension
                     complexType element).freeze

  class << self
    # element name -> the attributes the XSD allows
    def allowed_attributes
      @allowed_attributes ||= elements.to_h do |element|
        [element["name"], attributes_of(element)]
      end
    end

    # The attributes the XSD allows and a Sts::NisoSts model
    # does not map: "element (Class)" -> [attributes]. Empty at parity.
    def model_attribute_gaps
      model_classes.filter_map { |klass| gaps_of(klass) }.to_h
    end

    # The child elements the XSD allows and a Sts::NisoSts model does not
    # map: "element (Class)" -> [children]. Empty at parity.
    def model_child_gaps
      model_classes.filter_map { |klass| child_gaps_of(klass) }.to_h
    end

    # element name -> the child elements the XSD allows
    def allowed_children
      @allowed_children ||= elements.to_h do |element|
        [element["name"], children_of(element)]
      end
    end

    def children_of(element)
      type = element.at_xpath("./xsd:complexType") ||
        complex_types[element["type"].to_s.sub(PREFIX, "")]
      type ||= element.at_xpath("./xsd:simpleType")
      type ? own_and_group_children(type, []) : []
    end

    # The elements the schema set declares and no Sts model maps: the NISO
    # STS elements module names by Sts::NisoSts, the TBX module's by
    # Sts::TbxIsoTml (mml:math is the mml gem's ::Mml::V3::Math). Empty at
    # parity.
    def unmodelled_elements
      declared = elements.map { |element| element["name"] } +
        tbx_root.xpath("/xsd:schema/xsd:element").map do |e|
          "tbx:#{e['name']}"
        end
      declared - modelled_elements
    end

    private

    def modelled_elements
      all_sts_namespaces.flat_map do |mod|
        mod.constants.filter_map do |name|
          klass = mod.const_get(name)
          next unless model?(klass)

          mapped_elements(klass, mod)
        end
      end.flatten.uniq
    end

    def mapped_elements(klass, mod)
      mapping = klass.mappings[:xml]
      element = mapping.element_name.to_s
      # A TbxIsoTml class maps its element in the tbx namespace too.
      tbx_form = mod == Sts::TbxIsoTml ? "tbx:#{element}" : nil
      mapping.elements.flat_map { |rule| Array(rule.name).map(&:to_s) } +
        [element, tbx_form].compact
    end

    # Every Sts namespace models part of the STS set: NisoSts, IsoSts,
    # TbxIsoTml (the inline elements serve NISO STS too), Jats, …
    def all_sts_namespaces
      Sts.constants.filter_map do |name|
        mod = Sts.const_get(name)
        mod if mod.is_a?(Module) && mod.constants.any? do |n|
          model?(mod.const_get(n))
        end
      end
    end

    def tbx_root
      @tbx_root ||= Moxml.parse(File.read(TBX_XSD)).root
    end

    def model_classes
      Sts::NisoSts.constants.filter_map do |name|
        klass = Sts::NisoSts.const_get(name)
        klass if model?(klass)
      end
    end

    def model?(klass)
      serializable = klass.is_a?(Class) && klass < Lutaml::Model::Serializable
      serializable && klass.mappings[:xml]
    end

    def gaps_of(klass)
      element = klass.mappings[:xml].element_name.to_s
      return unless allowed_attributes.key?(element)

      missing = missing_attributes(element, mapped_by(klass))
      return if missing.empty?

      ["#{element} (#{klass.name.split('::').last})", missing]
    end

    # The XSD's attributes the class does not map.
    def missing_attributes(element, mapped)
      allowed_attributes[element] - mapped
    end

    def child_gaps_of(klass)
      element = klass.mappings[:xml].element_name.to_s
      return unless allowed_children.key?(element)

      missing = allowed_children[element] - mapped_children(klass)
      return if missing.empty?

      ["#{element} (#{klass.name.split('::').last})", missing]
    end

    def mapped_children(klass)
      klass.mappings[:xml].elements.flat_map do |rule|
        Array(rule.name).map(&:to_s)
      end
    end

    def own_and_group_children(node, seen)
      (own_children(node) + group_children(node, seen)).uniq
    end

    def own_children(node)
      node.xpath("./xsd:element").filter_map do |element|
        child_name(element)
      end
    end

    def child_name(element)
      return if element["ref"].nil? && element["name"].nil?
      return unless XSD_PARTICLES.include?(element.parent&.name)

      element["ref"] || element["name"]
    end

    def group_children(node, seen)
      node.xpath("./xsd:group").flat_map do |group|
        children_of_group(group, seen)
      end
    end

    def children_of_group(group, seen)
      name = group["ref"].to_s.sub(PREFIX, "")
      return if seen.include?(name) || child_groups[name].nil?

      seen.push(name)
      children = own_and_group_children(child_groups[name], seen)
      seen.pop
      children
    end

    def child_groups
      @child_groups ||= root.xpath("//xsd:group[@name]").to_h do |g|
        [g["name"], g]
      end
    end

    def mapped_by(klass)
      klass.mappings[:xml].attributes.map do |attribute|
        if attribute.namespace
          "#{attribute.namespace}:#{attribute.name}"
        else
          attribute.name
        end
      end
    end

    def elements
      root.xpath("/xsd:schema/xsd:element")
    end

    # The element's own type: inline, or a named one by reference.
    def attributes_of(element)
      type = element.at_xpath("./xsd:complexType") ||
        complex_types[element["type"].to_s.sub(PREFIX, "")]
      type ||= element.at_xpath("./xsd:simpleType")
      type ? own_and_group_attributes(type, []) : []
    end

    def own_and_group_attributes(node, seen)
      own = node.xpath("./xsd:attribute").map { |a| a["ref"] || a["name"] }
      (own + group_attributes(node, seen)).uniq
    end

    def group_attributes(node, seen)
      node.xpath("./xsd:attributeGroup").filter_map do |group|
        attributes_of_group(group, seen)
      end.flatten
    end

    def attributes_of_group(group, seen)
      name = group["ref"].to_s.sub(PREFIX, "")
      return if seen.include?(name) || attribute_groups[name].nil?

      seen.push(name)
      attributes = own_and_group_attributes(attribute_groups[name], seen)
      seen.pop
      attributes
    end

    def attribute_groups
      @attribute_groups ||= root.xpath("//xsd:attributeGroup[@name]")
        .to_h { |group| [group["name"], group] }
    end

    def complex_types
      @complex_types ||= root.xpath("//xsd:complexType[@name]")
        .to_h { |type| [type["name"], type] }
    end

    def root
      @root ||= Moxml.parse(File.read(ELEMENTS_XSD)).root
    end
  end
end
