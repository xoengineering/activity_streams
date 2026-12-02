RSpec.describe ActivityStreams::Reject do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Reject' do
    expect(described_class.new.type).to eq('Reject')
  end

  it 'is parsed from type Reject' do
    expect(ActivityStreams.parse('type' => 'Reject')).to be_a(described_class)
  end
end
