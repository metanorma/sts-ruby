# frozen_string_literal: true

source "https://rubygems.org"

# Specify your gem's dependencies in sts.gemspec
gemspec

gem "canon"
gem "lutaml", "~> 0.12.0"
# Test-only: the XSD parity example validates through Moxml's nokogiri
# adapter; lib/ itself runs on the default (leptris) adapter.
gem "nokogiri"
gem "rake"
gem "rspec"
gem "rubocop"
gem "rubocop-performance"
gem "rubocop-rake"
gem "rubocop-rspec"
gem "simplecov", require: false
# Moxml's XSD layer lazily requires rexml (lutaml/moxml#669); Ruby 4 no
# longer ships it as a default gem.
gem "rexml"
