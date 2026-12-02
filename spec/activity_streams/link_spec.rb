RSpec.describe ActivityStreams::Link do
  it 'defaults type to Link' do
    expect(described_class.new.type).to eq('Link')
  end

  it 'serializes every Link property' do
    link = described_class.new(
      height:     100,
      href:       'https://example.com/image.png',
      hreflang:   'en',
      id:         'https://example.com/links/1',
      media_type: 'image/png',
      name:       'An image',
      name_map:   { en: 'An image' },
      preview:    'https://example.com/preview.png',
      rel:        ['canonical'],
      width:      200
    )

    expect(link.to_h).to eq(
      height:    100,
      href:      'https://example.com/image.png',
      hreflang:  'en',
      id:        'https://example.com/links/1',
      mediaType: 'image/png',
      name:      'An image',
      nameMap:   { en: 'An image' },
      preview:   'https://example.com/preview.png',
      rel:       ['canonical'],
      type:      'Link',
      width:     200
    )
  end

  it 'is parsed from JSON with type Link' do
    link = ActivityStreams.parse('{"type":"Link","href":"https://example.com","mediaType":"text/html","foo":"bar"}')

    expect(link).to be_a(described_class)
    expect(link.href).to eq('https://example.com')
    expect(link.media_type).to eq('text/html')
    expect(link.additional_properties).to eq(foo: 'bar')
  end

  it 'is serialized when nested in an object' do
    object = ActivityStreams::Object.new(url: [described_class.new(href: 'https://example.com', media_type: 'text/html')])

    expect(object.to_h[:url]).to eq([{ href: 'https://example.com', mediaType: 'text/html', type: 'Link' }])
  end

  it 'serializes times in additional properties' do
    link = described_class.new(additional_properties: { customTime: Time.utc(2026, 1, 2) })

    expect(link.to_h).to eq(type: 'Link', customTime: '2026-01-02T00:00:00Z')
  end

  it 'round-trips through JSON' do
    input = { 'type' => 'Link', 'href' => 'https://example.com', 'rel' => 'alternate', 'extra' => 1 }

    expect(JSON.parse(ActivityStreams.parse(input).to_json)).to eq(input)
  end

  it 'compares by value' do
    link  = described_class.new(href: 'https://example.com')
    other = described_class.new(href: 'https://example.com')

    expect(link).to eq(other)
  end
end
