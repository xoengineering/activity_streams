RSpec.describe ActivityStreams::Invite do
  it 'is an Offer' do
    expect(described_class).to be < ActivityStreams::Offer
  end

  it 'defaults type to Invite' do
    expect(described_class.new.type).to eq('Invite')
  end

  it 'is parsed from type Invite' do
    expect(ActivityStreams.parse('type' => 'Invite')).to be_a(described_class)
  end
end
