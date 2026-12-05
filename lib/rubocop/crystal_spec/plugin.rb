require 'lint_roller'

module RuboCop
  module CrystalSpec
    class Plugin < LintRoller::Plugin
      def about
        LintRoller::About.new(
          name: 'rubocop-crystal_spec',
          version: '0.0.1',
          homepage: 'A RuboCop extension for converting Ruby spec libraries to Crystal\'s Spec module.',
          description: 'https://github.com/Zopolis4/rubocop-crystal_spec'
        )
      end

      def supported?(context)
        context.engine == :rubocop
      end

      def rules(_context)
        LintRoller::Rules.new(
          type: :path,
          config_format: :rubocop,
          value: Pathname.new(__dir__).join('../../../config/default.yml')
        )
      end
    end
  end
end
