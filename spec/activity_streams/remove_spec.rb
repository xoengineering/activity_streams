RSpec.describe ActivityStreams::Remove do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Remove' do
    expect(described_class.new.type).to eq('Remove')
  end

  it 'is parsed from type Remove' do
    expect(ActivityStreams.parse('type' => 'Remove')).to be_a(described_class)
  end
end
