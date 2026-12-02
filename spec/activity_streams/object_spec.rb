RSpec.describe ActivityStreams::Object do
  describe '#initialize' do
    it 'defaults type to Object' do
      object = described_class.new

      expect(object.type).to eq('Object')
    end

    it 'sets core properties' do
      object = described_class.new(
        attributed_to: 'https://example.com/users/alice',
        content:       '<p>Hello</p>',
        id:            'https://example.com/objects/1',
        name:          'A thing',
        published:     '2026-01-01T00:00:00Z',
        to:            ['https://www.w3.org/ns/activitystreams#Public']
      )

      expect(object.attributed_to).to eq('https://example.com/users/alice')
      expect(object.content).to eq('<p>Hello</p>')
      expect(object.id).to eq('https://example.com/objects/1')
      expect(object.name).to eq('A thing')
      expect(object.published).to eq('2026-01-01T00:00:00Z')
      expect(object.to).to eq(['https://www.w3.org/ns/activitystreams#Public'])
    end

    it 'allows overriding type' do
      object = described_class.new(type: 'CustomThing')

      expect(object.type).to eq('CustomThing')
    end
  end

  describe '#to_h' do
    it 'returns camelCase symbol keys with nils removed' do
      object = described_class.new(
        attributed_to: 'https://example.com/users/alice',
        id:            'https://example.com/objects/1',
        in_reply_to:   'https://example.com/objects/0',
        media_type:    'text/html'
      )

      expect(object.to_h).to eq(
        attributedTo: 'https://example.com/users/alice',
        id:           'https://example.com/objects/1',
        inReplyTo:    'https://example.com/objects/0',
        mediaType:    'text/html',
        type:         'Object'
      )
    end

    it 'puts @context, id, and type first' do
      object = described_class.new(
        content:         'Hi',
        id:              'https://example.com/objects/1',
        json_ld_context: 'https://www.w3.org/ns/activitystreams'
      )

      expect(object.to_h.keys.first(3)).to eq(%i[@context id type])
    end

    it 'serializes every core property' do
      object = described_class.new(
        attachment:    [],
        attributed_to: 'a',
        audience:      'b',
        bcc:           ['c'],
        bto:           ['d'],
        cc:            ['e'],
        content:       'f',
        content_map:   { en: 'f' },
        context:       'g',
        duration:      'PT5M',
        end_time:      'h',
        generator:     'i',
        icon:          'j',
        image:         'k',
        in_reply_to:   'l',
        likes:         'm',
        location:      'n',
        media_type:    'o',
        name:          'p',
        name_map:      { en: 'p' },
        preview:       'q',
        published:     'r',
        replies:       's',
        sensitive:     false,
        shares:        't',
        source:        { content: 'u', mediaType: 'text/markdown' },
        start_time:    'v',
        summary:       'w',
        summary_map:   { en: 'w' },
        tag:           [],
        to:            ['x'],
        updated:       'y',
        url:           'z'
      )

      expect(object.to_h).to eq(
        attachment:   [],
        attributedTo: 'a',
        audience:     'b',
        bcc:          ['c'],
        bto:          ['d'],
        cc:           ['e'],
        content:      'f',
        contentMap:   { en: 'f' },
        context:      'g',
        duration:     'PT5M',
        endTime:      'h',
        generator:    'i',
        icon:         'j',
        image:        'k',
        inReplyTo:    'l',
        likes:        'm',
        location:     'n',
        mediaType:    'o',
        name:         'p',
        nameMap:      { en: 'p' },
        preview:      'q',
        published:    'r',
        replies:      's',
        sensitive:    false,
        shares:       't',
        source:       { content: 'u', mediaType: 'text/markdown' },
        startTime:    'v',
        summary:      'w',
        summaryMap:   { en: 'w' },
        tag:          [],
        to:           ['x'],
        type:         'Object',
        updated:      'y',
        url:          'z'
      )
    end

    it 'serializes Time values as ISO 8601 UTC' do
      object = described_class.new(published: Time.new(2026, 1, 2, 3, 4, 5, '-08:00'))

      expect(object.to_h[:published]).to eq('2026-01-02T11:04:05Z')
    end

    it 'serializes nested objects without their own @context' do
      inner = described_class.new(id: 'https://example.com/inner', json_ld_context: 'https://www.w3.org/ns/activitystreams')
      outer = described_class.new(attachment: [inner], in_reply_to: inner)

      expect(outer.to_h[:attachment]).to eq([{ id: 'https://example.com/inner', type: 'Object' }])
      expect(outer.to_h[:inReplyTo]).to eq(id: 'https://example.com/inner', type: 'Object')
    end

    it 'includes additional properties after known properties' do
      object = described_class.new(additional_properties: { atomUri: 'https://example.com/atom' }, id: 'x')

      expect(object.to_h).to eq(id: 'x', type: 'Object', atomUri: 'https://example.com/atom')
    end

    it 'serializes objects and times in additional properties' do
      object = described_class.new(
        additional_properties: {
          customTime:   Time.utc(2026, 1, 2),
          customObject: described_class.new(id: 'y')
        }
      )

      expect(object.to_h).to eq(type: 'Object', customTime: '2026-01-02T00:00:00Z', customObject: { id: 'y', type: 'Object' })
    end
  end

  describe '#to_json' do
    it 'serializes to a JSON string' do
      object = described_class.new(id: 'https://example.com/objects/1', json_ld_context: 'https://www.w3.org/ns/activitystreams')

      expect(JSON.parse(object.to_json)).to eq(
        '@context' => 'https://www.w3.org/ns/activitystreams',
        'id'       => 'https://example.com/objects/1',
        'type'     => 'Object'
      )
    end
  end

  describe '#==' do
    it 'is equal when class and properties match' do
      object = described_class.new(id: 'x')
      other  = described_class.new(id: 'x')

      expect(object).to eq(other)
    end

    it 'is not equal when properties differ' do
      expect(described_class.new(id: 'x')).not_to eq(described_class.new(id: 'y'))
    end
  end
end
