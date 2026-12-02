RSpec.describe ActivityStreams::Leave do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Leave' do
    expect(described_class.new.type).to eq('Leave')
  end

  it 'is parsed from type Leave' do
    expect(ActivityStreams.parse('type' => 'Leave')).to be_a(described_class)
  end
end
