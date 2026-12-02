RSpec.describe ActivityStreams::View do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to View' do
    expect(described_class.new.type).to eq('View')
  end

  it 'is parsed from type View' do
    expect(ActivityStreams.parse('type' => 'View')).to be_a(described_class)
  end
end
