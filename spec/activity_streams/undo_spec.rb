RSpec.describe ActivityStreams::Undo do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Undo' do
    expect(described_class.new.type).to eq('Undo')
  end

  it 'is parsed from type Undo' do
    expect(ActivityStreams.parse('type' => 'Undo')).to be_a(described_class)
  end
end
