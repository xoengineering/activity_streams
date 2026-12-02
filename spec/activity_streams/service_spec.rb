RSpec.describe ActivityStreams::Service do
  it 'is an Actor' do
    expect(described_class).to be < ActivityStreams::Actor
  end

  it 'defaults type to Service' do
    expect(described_class.new.type).to eq('Service')
  end

  it 'is parsed from type Service' do
    expect(ActivityStreams.parse('type' => 'Service')).to be_a(described_class)
  end
end
