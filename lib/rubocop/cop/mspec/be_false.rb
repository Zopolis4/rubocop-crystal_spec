module RuboCop
  module Cop
    module MSpec
      # Crystal's Spec module does not have a == matcher.
      # Use the be_false matcher in place of == false.
      #
      #   # bad
      #   foo.should == false
      #
      #   # good
      #   foo.should be_false
      #
      #   # bad
      #   foo.should_not == false
      #
      #   # good
      #   foo.should_not be_false
      #
      class BeFalse < Base
        extend AutoCorrector

        MSG = 'Use `be_false` instead of `== false`.'

        # @!method be_false?(node)
        def_node_matcher :be_false?, <<~PATTERN
          (_ `(send _ {:should | :should_not}) :== (false))
        PATTERN

        def on_send(node)
          return unless be_false?(node)

          relevant_area = node.selector.join(node.first_argument.source_range)

          add_offense(relevant_area) do |corrector|
            corrector.replace(relevant_area, 'be_false')
          end
        end
      end
    end
  end
end
