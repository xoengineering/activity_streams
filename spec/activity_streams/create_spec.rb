RSpec.describe ActivityStreams::Create do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Create' do
    expect(described_class.new.type).to eq('Create')
  end

  it 'is parsed from type Create' do
    expect(ActivityStreams.parse('type' => 'Create')).to be_a(described_class)
  end
end
