# frozen_string_literal: true

require "fileutils"

module Sloop
  module Ops
    class CLI
      TEMPLATES = {
        "config/deploy.rb" => "config/deploy.rb",
        "Capfile" => "Capfile",
        "config/deploy/production.rb" => "config/deploy/production.rb"
      }.freeze
      CICD_TEMPLATES = %w[
        cicd.yml
        deploy.yml
        rspec_tests.yml
        rubocop_lint.yml
        scan_js.yml
        system-test.yml
      ].to_h { |name| [".github/workflows/#{name}", ".github/workflows/#{name}"] }.freeze

      def self.run(args)
        return usage unless %w[init cicd].include?(args.first)

        return usage unless args == ["init"] || args == ["cicd"]

        target = Dir.pwd
        templates = args.first == "cicd" ? CICD_TEMPLATES : TEMPLATES
        destination_files = templates.values.map { |path| File.join(target, path) }
        existing_files = destination_files.select { |path| File.exist?(path) || File.symlink?(path) }
        unless existing_files.empty?
          existing_files.each { |path| warn "Error: #{path} already exists" }
          return 1
        end

        templates.each do |source, destination|
          destination_path = File.join(target, destination)
          FileUtils.mkdir_p(File.dirname(destination_path))
          FileUtils.cp(File.join(__dir__, "../../../templates", source), destination_path)
          puts "Created #{destination_path}"
        end

        if args.first == "init"
          unless system("wheneverize", ".", chdir: target)
            warn "Error: wheneverize failed"
            return 1
          end
        end

        0
      rescue SystemCallError => e
        warn "Error: #{e.message}"
        1
      end

      def self.usage
        warn "Usage: sloop-ops init | cicd"
        1
      end
      private_class_method :usage
    end
  end
end
