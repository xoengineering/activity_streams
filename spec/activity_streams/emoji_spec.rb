RSpec.describe ActivityStreams::Emoji do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Emoji' do
    expect(described_class.new.type).to eq('Emoji')
  end

  it 'is parsed from type Emoji' do
    expect(ActivityStreams.parse('type' => 'Emoji')).to be_a(described_class)
  end
end
