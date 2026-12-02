RSpec.describe ActivityStreams::Listen do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Listen' do
    expect(described_class.new.type).to eq('Listen')
  end

  it 'is parsed from type Listen' do
    expect(ActivityStreams.parse('type' => 'Listen')).to be_a(described_class)
  end
end
