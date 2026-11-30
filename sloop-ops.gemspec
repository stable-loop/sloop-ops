# frozen_string_literal: true

require_relative "lib/sloop/ops/version"

Gem::Specification.new do |spec|
  spec.name = "sloop-ops"
  spec.version = Sloop::Ops::VERSION
  spec.authors = ["Jorge Lebrijo"]
  spec.email = ["jlebrijo@gmail.com"]
  spec.summary = "Shared deployment and operations dependencies for Stableloop applications"
  spec.description = "Provides shared deployment, scheduling, and background job dependencies for Stableloop applications."
  spec.homepage = "https://github.com/jlebrijo/sloop-ops"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.4"

  spec.files = Dir.chdir(__dir__) do
    Dir["exe/*", "lib/**/*", "templates/**/*", "README.md", "LICENSE"].select { |path| File.file?(path) }
  end
  spec.require_paths = ["lib"]
  spec.bindir = "exe"
  spec.executables = ["sloop-ops"]

  spec.add_dependency "capistrano3-puma"
  spec.add_dependency "capistrano-sidekiq"
  spec.add_dependency "prun-ops"
  spec.add_dependency "sidekiq"
  spec.add_dependency "whenever"
  spec.add_dependency "whenever-test"
end
