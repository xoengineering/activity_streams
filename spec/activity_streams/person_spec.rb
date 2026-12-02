RSpec.describe ActivityStreams::Person do
  it 'is an Actor' do
    expect(described_class).to be < ActivityStreams::Actor
  end

  it 'defaults type to Person' do
    expect(described_class.new.type).to eq('Person')
  end

  it 'is parsed from type Person' do
    expect(ActivityStreams.parse('type' => 'Person')).to be_a(described_class)
  end
end
