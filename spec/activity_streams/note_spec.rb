RSpec.describe ActivityStreams::Note do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Note' do
    expect(described_class.new.type).to eq('Note')
  end

  it 'is parsed from type Note' do
    expect(ActivityStreams.parse('type' => 'Note')).to be_a(described_class)
  end
end
