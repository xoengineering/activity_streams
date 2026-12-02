RSpec.describe ActivityStreams::Follow do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Follow' do
    expect(described_class.new.type).to eq('Follow')
  end

  it 'is parsed from type Follow' do
    expect(ActivityStreams.parse('type' => 'Follow')).to be_a(described_class)
  end
end
