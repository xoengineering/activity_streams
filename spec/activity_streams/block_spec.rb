RSpec.describe ActivityStreams::Block do
  it 'is an Ignore' do
    expect(described_class).to be < ActivityStreams::Ignore
  end

  it 'defaults type to Block' do
    expect(described_class.new.type).to eq('Block')
  end

  it 'is parsed from type Block' do
    expect(ActivityStreams.parse('type' => 'Block')).to be_a(described_class)
  end
end
