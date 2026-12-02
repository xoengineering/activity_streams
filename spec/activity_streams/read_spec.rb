RSpec.describe ActivityStreams::Read do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Read' do
    expect(described_class.new.type).to eq('Read')
  end

  it 'is parsed from type Read' do
    expect(ActivityStreams.parse('type' => 'Read')).to be_a(described_class)
  end
end
