module RuboCop
  module Cop
    module MSpec
      # Crystal's Spec module does not have a == matcher.
      # Use the be_true matcher in place of == true.
      #
      #   # bad
      #   foo.should == true
      #
      #   # good
      #   foo.should be_true
      #
      #   # bad
      #   foo.should_not == true
      #
      #   # good
      #   foo.should_not be_true
      #
      class BeTrue < Base
        extend AutoCorrector

        MSG = 'Use `be_true` instead of `== true`.'

        # @!method be_true?(node)
        def_node_matcher :be_true?, <<~PATTERN
          (_ `(send _ {:should | :should_not}) :== (true))
        PATTERN

        def on_send(node)
          return unless be_true?(node)

          relevant_area = node.selector.join(node.first_argument.source_range)

          add_offense(relevant_area) do |corrector|
            corrector.replace(relevant_area, 'be_true')
          end
        end
      end
    end
  end
end
