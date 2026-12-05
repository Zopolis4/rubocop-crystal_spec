RSpec.describe RuboCop::Cop::MSpec::BeTrue, :config do
  # I could technically do actual behavior verification using MSpec and Crystal's Spec module similar to what is done in rubocop-crystal.
  # However, I don't want to.

  it 'registers an offense on .should == true' do
    expect_offense(<<~RUBY)
      x.should == true
               ^^^^^^^ Use `be_true` instead of `== true`.
    RUBY

    expect_correction(<<~RUBY)
      x.should be_true
    RUBY
  end

  it 'registers an offense on .should_not == true' do
    expect_offense(<<~RUBY)
      x.should_not == true
                   ^^^^^^^ Use `be_true` instead of `== true`.
    RUBY

    expect_correction(<<~RUBY)
      x.should_not be_true
    RUBY
  end

  it 'does not register an offense on .should be_true' do
    expect_no_offenses(<<~RUBY)
      foo.should be_true
    RUBY
  end

  it 'does not register an offense on .should eq true' do
    expect_no_offenses(<<~RUBY)
      bar.should eq true
    RUBY
  end

  it 'does not register an offense on .should_not be_true' do
    expect_no_offenses(<<~RUBY)
      foo.should_not be_true
    RUBY
  end

  it 'does not register an offense on .should_not eq true' do
    expect_no_offenses(<<~RUBY)
      bar.should_not eq true
    RUBY
  end

  it 'does not register an offense on regular usage of == true' do
    expect_no_offenses(<<~RUBY)
      puts "yay" if brisk == true
    RUBY
  end
end
