RSpec.describe ActivityStreams::Mention do
  it 'is a Link' do
    expect(described_class).to be < ActivityStreams::Link
  end

  it 'defaults type to Mention' do
    expect(described_class.new.type).to eq('Mention')
  end

  it 'is parsed from type Mention' do
    expect(ActivityStreams.parse('type' => 'Mention')).to be_a(described_class)
  end
end
