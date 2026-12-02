RSpec.describe ActivityStreams::Delete do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Delete' do
    expect(described_class.new.type).to eq('Delete')
  end

  it 'is parsed from type Delete' do
    expect(ActivityStreams.parse('type' => 'Delete')).to be_a(described_class)
  end
end
