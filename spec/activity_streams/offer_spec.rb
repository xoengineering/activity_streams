RSpec.describe ActivityStreams::Offer do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Offer' do
    expect(described_class.new.type).to eq('Offer')
  end

  it 'is parsed from type Offer' do
    expect(ActivityStreams.parse('type' => 'Offer')).to be_a(described_class)
  end
end
