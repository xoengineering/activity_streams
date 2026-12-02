RSpec.describe ActivityStreams::Hashtag do
  it 'is a Link' do
    expect(described_class).to be < ActivityStreams::Link
  end

  it 'defaults type to Hashtag' do
    expect(described_class.new.type).to eq('Hashtag')
  end

  it 'is parsed from type Hashtag' do
    expect(ActivityStreams.parse('type' => 'Hashtag')).to be_a(described_class)
  end
end
