RSpec.describe ActivityStreams::Video do
  it 'is a Document' do
    expect(described_class).to be < ActivityStreams::Document
  end

  it 'defaults type to Video' do
    expect(described_class.new.type).to eq('Video')
  end

  it 'is parsed from type Video' do
    expect(ActivityStreams.parse('type' => 'Video')).to be_a(described_class)
  end
end
