RSpec.describe ActivityStreams::Parser do
  subject(:parser) { described_class.new }

  describe '#parse' do
    it 'parses a JSON string' do
      object = parser.parse('{"type":"Object","id":"https://example.com/objects/1"}')

      expect(object).to be_a(ActivityStreams::Object)
      expect(object.id).to eq('https://example.com/objects/1')
    end

    it 'parses a hash with string keys' do
      object = parser.parse('type' => 'Object', 'id' => 'https://example.com/objects/1')

      expect(object.id).to eq('https://example.com/objects/1')
    end

    it 'parses a hash with symbol keys' do
      object = parser.parse(type: 'Object', id: 'https://example.com/objects/1')

      expect(object.id).to eq('https://example.com/objects/1')
    end

    it 'maps camelCase JSON properties to snake_case attributes' do
      object = parser.parse(
        'type'         => 'Object',
        'attributedTo' => 'https://example.com/users/alice',
        'inReplyTo'    => 'https://example.com/objects/0',
        'mediaType'    => 'text/html'
      )

      expect(object.attributed_to).to eq('https://example.com/users/alice')
      expect(object.in_reply_to).to eq('https://example.com/objects/0')
      expect(object.media_type).to eq('text/html')
    end

    it 'maps @context to json_ld_context' do
      object = parser.parse('@context' => 'https://www.w3.org/ns/activitystreams', 'type' => 'Object')

      expect(object.json_ld_context).to eq('https://www.w3.org/ns/activitystreams')
    end

    it 'keeps unknown properties in additional_properties' do
      object = parser.parse('type' => 'Object', 'atomUri' => 'https://example.com/atom', 'conversation' => 'tag:x')

      expect(object.additional_properties).to eq(atomUri: 'https://example.com/atom', conversation: 'tag:x')
    end

    it 'parses nested typed hashes into objects' do
      object = parser.parse(
        'type'       => 'Object',
        'attachment' => [{ 'type' => 'Object', 'id' => 'https://example.com/a' }],
        'inReplyTo'  => { 'type' => 'Object', 'id' => 'https://example.com/b' }
      )

      expect(object.attachment.first).to be_a(ActivityStreams::Object)
      expect(object.attachment.first.id).to eq('https://example.com/a')
      expect(object.in_reply_to.id).to eq('https://example.com/b')
    end

    it 'leaves untyped nested hashes as hashes' do
      object = parser.parse('type' => 'Object', 'source' => { 'content' => 'hi', 'mediaType' => 'text/plain' })

      expect(object.source).to eq(content: 'hi', mediaType: 'text/plain')
    end

    it 'falls back to Object for unknown types and keeps the type' do
      object = parser.parse('type' => 'SomethingNew', 'id' => 'x')

      expect(object).to be_an_instance_of(ActivityStreams::Object)
      expect(object.type).to eq('SomethingNew')
    end

    it 'uses the first known type when type is an array' do
      object = parser.parse('type' => %w[SomethingNew Link], 'href' => 'https://example.com')

      expect(object).to be_a(ActivityStreams::Link)
      expect(object.type).to eq(%w[SomethingNew Link])
    end

    it 'round-trips to the same hash' do
      input = {
        '@context'     => 'https://www.w3.org/ns/activitystreams',
        'id'           => 'https://example.com/objects/1',
        'type'         => 'Object',
        'attributedTo' => 'https://example.com/users/alice',
        'contentMap'   => { 'en' => 'Hello' },
        'atomUri'      => 'https://example.com/atom'
      }

      expect(JSON.parse(parser.parse(input).to_json)).to eq(input)
    end

    it 'raises ParseError for invalid JSON' do
      expect { parser.parse('{not json') }.to raise_error(ActivityStreams::ParseError)
    end

    it 'raises ParseError when the input is not a JSON object' do
      expect { parser.parse('[1, 2]') }.to raise_error(ActivityStreams::ParseError)
    end
  end
end
