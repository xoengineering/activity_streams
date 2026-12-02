RSpec.describe ActivityStreams::Like do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Like' do
    expect(described_class.new.type).to eq('Like')
  end

  it 'is parsed from type Like' do
    expect(ActivityStreams.parse('type' => 'Like')).to be_a(described_class)
  end
end
