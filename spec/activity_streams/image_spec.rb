RSpec.describe ActivityStreams::Image do
  it 'is a Document' do
    expect(described_class).to be < ActivityStreams::Document
  end

  it 'defaults type to Image' do
    expect(described_class.new.type).to eq('Image')
  end

  it 'is parsed from type Image' do
    expect(ActivityStreams.parse('type' => 'Image')).to be_a(described_class)
  end
end
