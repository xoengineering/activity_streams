RSpec.describe ActivityStreams::Organization do
  it 'is an Actor' do
    expect(described_class).to be < ActivityStreams::Actor
  end

  it 'defaults type to Organization' do
    expect(described_class.new.type).to eq('Organization')
  end

  it 'is parsed from type Organization' do
    expect(ActivityStreams.parse('type' => 'Organization')).to be_a(described_class)
  end
end
