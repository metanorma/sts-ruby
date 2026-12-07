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
  PREFIX = /\A.*:/

  class << self
    # element name -> the attributes the XSD allows
    def allowed_attributes
      @allowed_attributes ||= elements.to_h do |element|
        [element["name"], attributes_of(element)]
      end
    end

    # The non-xlink attributes the XSD allows and a Sts::NisoSts model
    # does not map: "element (Class)" -> [attributes]. Empty at parity.
    def model_attribute_gaps
      model_classes.filter_map { |klass| gaps_of(klass) }.to_h
    end

    private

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

    # The XSD's attributes the class does not map; the xlink:* ones are
    # parked for the later tranche.
    def missing_attributes(element, mapped)
      (allowed_attributes[element] - mapped).reject do |attribute|
        attribute.start_with?("xlink:")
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
