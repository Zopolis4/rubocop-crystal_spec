module RuboCop
  module Cop
    module MSpec
      # Do not require a custom spec helper that contains MSpec-specific code, such as calling MSpecRun.main
      # (This is mostly just for ruby/spec, and might be useless/actively unhelpful for other projects)
      # Instead, require Crystal's Spec module.
      #
      #   # good
      #   require './spec_helper'
      #
      #   # bad
      #   require "spec_helper"
      #   require "../spec_helper"
      #   require '../../spec_helper'
      #
      #   # good
      #   require "spec"
      #
      class SpecHelper < Base
        extend AutoCorrector

        MSG = 'Use require "spec" instead of requiring a custom spec_helper file.'
        RESTRICT_ON_SEND = [:require]

        # @!method require_spec_helper?(node)
        def_node_matcher :require_spec_helper?, <<~PATTERN
          (send nil? :require (str _))
        PATTERN

        def on_send(node)
          return unless require_spec_helper?(node)

          require_path = node.first_argument.value

          # If the spec_helper file being required is in the same directory as the spec, that's probably fine.
          # This is a pretty crude way of checking that and we could instead check via looking for the actual file but that would be a bit of a pain to test.
          return if require_path == './spec_helper'

          return unless File.basename(require_path) == 'spec_helper'

          add_offense(node) do |corrector|
            corrector.replace(node, 'require "spec"')
          end
        end
      end
    end
  end
end
