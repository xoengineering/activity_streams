RSpec.describe ActivityStreams::Page do
  it 'is a Document' do
    expect(described_class).to be < ActivityStreams::Document
  end

  it 'defaults type to Page' do
    expect(described_class.new.type).to eq('Page')
  end

  it 'is parsed from type Page' do
    expect(ActivityStreams.parse('type' => 'Page')).to be_a(described_class)
  end
end
