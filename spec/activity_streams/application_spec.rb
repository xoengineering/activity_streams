RSpec.describe ActivityStreams::Application do
  it 'is an Actor' do
    expect(described_class).to be < ActivityStreams::Actor
  end

  it 'defaults type to Application' do
    expect(described_class.new.type).to eq('Application')
  end

  it 'is parsed from type Application' do
    expect(ActivityStreams.parse('type' => 'Application')).to be_a(described_class)
  end
end
