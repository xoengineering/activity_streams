RSpec.describe ActivityStreams::Flag do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Flag' do
    expect(described_class.new.type).to eq('Flag')
  end

  it 'is parsed from type Flag' do
    expect(ActivityStreams.parse('type' => 'Flag')).to be_a(described_class)
  end
end
