RSpec.describe ActivityStreams::Update do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Update' do
    expect(described_class.new.type).to eq('Update')
  end

  it 'is parsed from type Update' do
    expect(ActivityStreams.parse('type' => 'Update')).to be_a(described_class)
  end
end
