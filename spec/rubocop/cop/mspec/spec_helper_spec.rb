RSpec.describe RuboCop::Cop::MSpec::SpecHelper, :config do
  it 'registers an offense when requiring an absolute spec_helper' do
    expect_offense(<<~RUBY)
      require "spec_helper"
      ^^^^^^^^^^^^^^^^^^^^^ Use require "spec" instead of requiring a custom spec_helper file.
    RUBY

    expect_correction(<<~RUBY)
      require "spec"
    RUBY
  end

  it 'registers an offense when requiring a relative spec_helper up one directory' do
    expect_offense(<<~RUBY)
      require "../spec_helper"
      ^^^^^^^^^^^^^^^^^^^^^^^^ Use require "spec" instead of requiring a custom spec_helper file.
    RUBY

    expect_correction(<<~RUBY)
      require "spec"
    RUBY
  end

  it 'registers an offense when requiring a relative spec_helper up two directories' do
    expect_offense(<<~RUBY)
      require "../../spec_helper"
      ^^^^^^^^^^^^^^^^^^^^^^^^^^^ Use require "spec" instead of requiring a custom spec_helper file.
    RUBY

    expect_correction(<<~RUBY)
      require "spec"
    RUBY
  end

  it 'does not register an offense when requiring a local spec_helper in the same directory' do
    expect_no_offenses(<<~RUBY)
      require "./spec_helper"
    RUBY
  end

  it 'does not register an offense when requiring spec' do
    expect_no_offenses(<<~RUBY)
      require "spec"
    RUBY
  end

  it 'does not register an offense when requiring anything that contains spec_helper' do
    expect_no_offenses(<<~RUBY)
      require "deluxe_spec_helper"
    RUBY
  end
end
