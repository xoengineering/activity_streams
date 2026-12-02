RSpec.describe ActivityStreams::TentativeAccept do
  it 'is an Accept' do
    expect(described_class).to be < ActivityStreams::Accept
  end

  it 'defaults type to TentativeAccept' do
    expect(described_class.new.type).to eq('TentativeAccept')
  end

  it 'is parsed from type TentativeAccept' do
    expect(ActivityStreams.parse('type' => 'TentativeAccept')).to be_a(described_class)
  end
end
