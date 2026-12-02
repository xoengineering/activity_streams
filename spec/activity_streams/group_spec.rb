RSpec.describe ActivityStreams::Group do
  it 'is an Actor' do
    expect(described_class).to be < ActivityStreams::Actor
  end

  it 'defaults type to Group' do
    expect(described_class.new.type).to eq('Group')
  end

  it 'is parsed from type Group' do
    expect(ActivityStreams.parse('type' => 'Group')).to be_a(described_class)
  end
end
