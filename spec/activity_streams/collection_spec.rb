RSpec.describe ActivityStreams::Collection do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Collection' do
    expect(described_class.new.type).to eq('Collection')
  end

  it 'is parsed from type Collection' do
    expect(ActivityStreams.parse('type' => 'Collection')).to be_a(described_class)
  end

  it 'serializes collection properties alongside object properties' do
    collection = described_class.new(
      current:     'https://example.com/collection?page=2',
      first:       'https://example.com/collection?page=1',
      id:          'https://example.com/collection',
      items:       [ActivityStreams::Object.new(name: 'One', type: 'Note')],
      last:        'https://example.com/collection?page=3',
      total_items: 1
    )

    expect(collection.to_h).to eq(
      current:    'https://example.com/collection?page=2',
      first:      'https://example.com/collection?page=1',
      id:         'https://example.com/collection',
      items:      [{ name: 'One', type: 'Note' }],
      last:       'https://example.com/collection?page=3',
      totalItems: 1,
      type:       'Collection'
    )
  end

  it 'parses collection properties and nested objects' do
    collection = ActivityStreams.parse(
      'type'       => 'Collection',
      'current'    => 'https://example.com/collection?page=2',
      'first'      => { 'type' => 'Object', 'id' => 'https://example.com/collection?page=1' },
      'items'      => [{ 'type' => 'Object', 'name' => 'One' }, 'https://example.com/objects/2'],
      'last'       => 'https://example.com/collection?page=3',
      'totalItems' => 2
    )

    expect(collection.current).to eq('https://example.com/collection?page=2')
    expect(collection.first).to eq(ActivityStreams::Object.new(id: 'https://example.com/collection?page=1'))
    expect(collection.items).to eq([ActivityStreams::Object.new(name: 'One'), 'https://example.com/objects/2'])
    expect(collection.last).to eq('https://example.com/collection?page=3')
    expect(collection.total_items).to eq(2)
    expect(collection.additional_properties).to eq({})
  end
end
