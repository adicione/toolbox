require_relative "lib/toolbox/version"

Gem::Specification.new do |spec|
  spec.name = "toolbox"
  spec.version = Toolbox::VERSION
  spec.authors = [ "Ayres Narita" ]
  spec.summary = "Shared components and utilities for Rails applications."
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir.chdir(__dir__) do
    Dir["{app,config,lib}/**/*", "README.md", "CHANGELOG.md", "LICENSE.txt"]
  end

  spec.add_dependency "rails", ">= 8.0"
  spec.add_dependency "view_component", ">= 4.0"
  spec.add_dependency "superstyles", ">= 0.1"
end
