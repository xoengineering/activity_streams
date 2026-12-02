RSpec.describe ActivityStreams::TentativeReject do
  it 'is a Reject' do
    expect(described_class).to be < ActivityStreams::Reject
  end

  it 'defaults type to TentativeReject' do
    expect(described_class.new.type).to eq('TentativeReject')
  end

  it 'is parsed from type TentativeReject' do
    expect(ActivityStreams.parse('type' => 'TentativeReject')).to be_a(described_class)
  end
end
