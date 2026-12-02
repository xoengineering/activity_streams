RSpec.describe ActivityStreams::Event do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Event' do
    expect(described_class.new.type).to eq('Event')
  end

  it 'is parsed from type Event' do
    expect(ActivityStreams.parse('type' => 'Event')).to be_a(described_class)
  end
end
