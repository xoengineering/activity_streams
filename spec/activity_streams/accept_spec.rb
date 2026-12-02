RSpec.describe ActivityStreams::Accept do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Accept' do
    expect(described_class.new.type).to eq('Accept')
  end

  it 'is parsed from type Accept' do
    expect(ActivityStreams.parse('type' => 'Accept')).to be_a(described_class)
  end
end
