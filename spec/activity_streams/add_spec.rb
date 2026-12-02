RSpec.describe ActivityStreams::Add do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Add' do
    expect(described_class.new.type).to eq('Add')
  end

  it 'is parsed from type Add' do
    expect(ActivityStreams.parse('type' => 'Add')).to be_a(described_class)
  end
end
