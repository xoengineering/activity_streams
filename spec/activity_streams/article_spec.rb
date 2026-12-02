RSpec.describe ActivityStreams::Article do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Article' do
    expect(described_class.new.type).to eq('Article')
  end

  it 'is parsed from type Article' do
    expect(ActivityStreams.parse('type' => 'Article')).to be_a(described_class)
  end
end
