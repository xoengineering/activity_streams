RSpec.describe ActivityStreams::Ignore do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Ignore' do
    expect(described_class.new.type).to eq('Ignore')
  end

  it 'is parsed from type Ignore' do
    expect(ActivityStreams.parse('type' => 'Ignore')).to be_a(described_class)
  end
end
