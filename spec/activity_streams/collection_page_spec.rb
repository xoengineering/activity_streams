RSpec.describe ActivityStreams::CollectionPage do
  it 'is a Collection' do
    expect(described_class).to be < ActivityStreams::Collection
  end

  it 'defaults type to CollectionPage' do
    expect(described_class.new.type).to eq('CollectionPage')
  end

  it 'is parsed from type CollectionPage' do
    expect(ActivityStreams.parse('type' => 'CollectionPage')).to be_a(described_class)
  end

  it 'serializes next_page, part_of, and previous_page as next, partOf, and prev' do
    page = described_class.new(
      items:         ['https://example.com/objects/1'],
      next_page:     'https://example.com/collection?page=3',
      part_of:       'https://example.com/collection',
      previous_page: 'https://example.com/collection?page=1'
    )

    expect(page.to_h).to eq(
      items:  ['https://example.com/objects/1'],
      next:   'https://example.com/collection?page=3',
      partOf: 'https://example.com/collection',
      prev:   'https://example.com/collection?page=1',
      type:   'CollectionPage'
    )
  end

  it 'parses next, partOf, and prev' do
    page = ActivityStreams.parse(
      'type'   => 'CollectionPage',
      'next'   => 'https://example.com/collection?page=3',
      'partOf' => { 'type' => 'Collection', 'id' => 'https://example.com/collection' },
      'prev'   => 'https://example.com/collection?page=1'
    )

    expect(page.next_page).to eq('https://example.com/collection?page=3')
    expect(page.part_of).to eq(ActivityStreams::Collection.new(id: 'https://example.com/collection'))
    expect(page.previous_page).to eq('https://example.com/collection?page=1')
    expect(page.additional_properties).to eq({})
  end
end
