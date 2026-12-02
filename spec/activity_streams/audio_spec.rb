RSpec.describe ActivityStreams::Audio do
  it 'is a Document' do
    expect(described_class).to be < ActivityStreams::Document
  end

  it 'defaults type to Audio' do
    expect(described_class.new.type).to eq('Audio')
  end

  it 'is parsed from type Audio' do
    expect(ActivityStreams.parse('type' => 'Audio')).to be_a(described_class)
  end
end
