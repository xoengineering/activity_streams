RSpec.describe ActivityStreams::OrderedCollectionPage do
  it 'is an OrderedCollection' do
    expect(described_class).to be < ActivityStreams::OrderedCollection
  end

  it 'defaults type to OrderedCollectionPage' do
    expect(described_class.new.type).to eq('OrderedCollectionPage')
  end

  it 'is parsed from type OrderedCollectionPage' do
    expect(ActivityStreams.parse('type' => 'OrderedCollectionPage')).to be_a(described_class)
  end

  it 'serializes page properties alongside ordered collection properties' do
    page = described_class.new(
      next_page:     'https://example.com/outbox?page=3',
      ordered_items: ['https://example.com/activities/1'],
      part_of:       'https://example.com/outbox',
      previous_page: 'https://example.com/outbox?page=1',
      start_index:   20
    )

    expect(page.to_h).to eq(
      next:         'https://example.com/outbox?page=3',
      orderedItems: ['https://example.com/activities/1'],
      partOf:       'https://example.com/outbox',
      prev:         'https://example.com/outbox?page=1',
      startIndex:   20,
      type:         'OrderedCollectionPage'
    )
  end

  it 'parses page properties and ordered items' do
    page = ActivityStreams.parse(
      'type'         => 'OrderedCollectionPage',
      'next'         => 'https://example.com/outbox?page=3',
      'orderedItems' => [{ 'type' => 'Create', 'id' => 'https://example.com/activities/1' }],
      'partOf'       => 'https://example.com/outbox',
      'prev'         => 'https://example.com/outbox?page=1',
      'startIndex'   => 20
    )

    expect(page.next_page).to eq('https://example.com/outbox?page=3')
    expect(page.ordered_items).to eq([ActivityStreams::Create.new(id: 'https://example.com/activities/1')])
    expect(page.part_of).to eq('https://example.com/outbox')
    expect(page.previous_page).to eq('https://example.com/outbox?page=1')
    expect(page.start_index).to eq(20)
    expect(page.additional_properties).to eq({})
  end
end
