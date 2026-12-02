RSpec.describe ActivityStreams::Announce do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Announce' do
    expect(described_class.new.type).to eq('Announce')
  end

  it 'is parsed from type Announce' do
    expect(ActivityStreams.parse('type' => 'Announce')).to be_a(described_class)
  end
end
