RSpec.describe ActivityStreams::Arrive do
  it 'is an IntransitiveActivity' do
    expect(described_class).to be < ActivityStreams::IntransitiveActivity
  end

  it 'defaults type to Arrive' do
    expect(described_class.new.type).to eq('Arrive')
  end

  it 'is parsed from type Arrive' do
    expect(ActivityStreams.parse('type' => 'Arrive')).to be_a(described_class)
  end
end
