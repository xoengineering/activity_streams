RSpec.describe ActivityStreams::OrderedCollection do
  it 'is a Collection' do
    expect(described_class).to be < ActivityStreams::Collection
  end

  it 'defaults type to OrderedCollection' do
    expect(described_class.new.type).to eq('OrderedCollection')
  end

  it 'is parsed from type OrderedCollection' do
    expect(ActivityStreams.parse('type' => 'OrderedCollection')).to be_a(described_class)
  end

  it 'serializes orderedItems alongside collection properties' do
    collection = described_class.new(
      ordered_items: [ActivityStreams::Object.new(name: 'One', type: 'Note'), 'https://example.com/objects/2'],
      total_items:   2
    )

    expect(collection.to_h).to eq(
      orderedItems: [{ name: 'One', type: 'Note' }, 'https://example.com/objects/2'],
      totalItems:   2,
      type:         'OrderedCollection'
    )
  end

  it 'parses orderedItems' do
    collection = ActivityStreams.parse(
      'type'         => 'OrderedCollection',
      'orderedItems' => [{ 'type' => 'Object', 'name' => 'One' }, 'https://example.com/objects/2'],
      'totalItems'   => 2
    )

    expect(collection.ordered_items).to eq([ActivityStreams::Object.new(name: 'One'), 'https://example.com/objects/2'])
    expect(collection.total_items).to eq(2)
    expect(collection.additional_properties).to eq({})
  end
end
