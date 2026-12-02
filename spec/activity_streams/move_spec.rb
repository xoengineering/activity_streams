RSpec.describe ActivityStreams::Move do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Move' do
    expect(described_class.new.type).to eq('Move')
  end

  it 'is parsed from type Move' do
    expect(ActivityStreams.parse('type' => 'Move')).to be_a(described_class)
  end
end
