RSpec.describe ActivityStreams::Travel do
  it 'is an IntransitiveActivity' do
    expect(described_class).to be < ActivityStreams::IntransitiveActivity
  end

  it 'defaults type to Travel' do
    expect(described_class.new.type).to eq('Travel')
  end

  it 'is parsed from type Travel' do
    expect(ActivityStreams.parse('type' => 'Travel')).to be_a(described_class)
  end
end
