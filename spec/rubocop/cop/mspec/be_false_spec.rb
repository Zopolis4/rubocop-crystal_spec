RSpec.describe RuboCop::Cop::MSpec::BeFalse, :config do
  it 'registers an offense on .should == false' do
    expect_offense(<<~RUBY)
      x.should == false
               ^^^^^^^^ Use `be_false` instead of `== false`.
    RUBY

    expect_correction(<<~RUBY)
      x.should be_false
    RUBY
  end

  it 'registers an offense on .should_not == false' do
    expect_offense(<<~RUBY)
      x.should_not == false
                   ^^^^^^^^ Use `be_false` instead of `== false`.
    RUBY

    expect_correction(<<~RUBY)
      x.should_not be_false
    RUBY
  end

  it 'does not register an offense on .should be_false' do
    expect_no_offenses(<<~RUBY)
      foo.should be_false
    RUBY
  end

  it 'does not register an offense on .should eq false' do
    expect_no_offenses(<<~RUBY)
      bar.should eq false
    RUBY
  end

  it 'does not register an offense on .should_not be_false' do
    expect_no_offenses(<<~RUBY)
      foo.should_not be_false
    RUBY
  end

  it 'does not register an offense on .should_not eq false' do
    expect_no_offenses(<<~RUBY)
      bar.should_not eq false
    RUBY
  end

  it 'does not register an offense on regular usage of == false' do
    expect_no_offenses(<<~RUBY)
      puts "aw" if brisk == false
    RUBY
  end
end
