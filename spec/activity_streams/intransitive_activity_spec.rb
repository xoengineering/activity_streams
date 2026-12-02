RSpec.describe ActivityStreams::IntransitiveActivity do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to IntransitiveActivity' do
    expect(described_class.new.type).to eq('IntransitiveActivity')
  end

  it 'is parsed from type IntransitiveActivity' do
    expect(ActivityStreams.parse('type' => 'IntransitiveActivity')).to be_a(described_class)
  end
end
