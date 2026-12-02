RSpec.describe ActivityStreams::Parser do
  context 'with a Mastodon Create of a Note' do
    subject(:create) { described_class.new.parse(json) }

    let(:json) { fixture 'mastodon/create_note.json' }

    it 'parses the activity as a Create' do
      expect(create).to be_a(ActivityStreams::Create)
      expect(create.actor).to eq('https://example.com/users/alice')
      expect(create.published).to eq('2026-11-30T18:24:05Z')
    end

    it 'parses the object as a Note' do
      note = create.object

      expect(note).to be_a(ActivityStreams::Note)
      expect(note.attributed_to).to eq('https://example.com/users/alice')
      expect(note.sensitive).to be(false)
      expect(note.additional_properties).to eq(
        atomUri:          'https://example.com/users/alice/statuses/113571234567890123',
        conversation:     'tag:example.com,2026-11-30:objectId=4567890:objectType=Conversation',
        inReplyToAtomUri: nil
      )
    end

    it 'parses the attachment as a Document with Mastodon media properties' do
      attachment = create.object.attachment.first

      expect(attachment).to be_a(ActivityStreams::Document)
      expect(attachment.blurhash).to eq('UBL_:rOpGG-oBUNG,qRj2so|=eE1w^n4S5NH')
      expect(attachment.focal_point).to eq([-0.25, 0.5])
      expect(attachment.height).to eq(1080)
      expect(attachment.width).to eq(1920)
    end

    it 'parses the tags as a Mention and a Hashtag' do
      mention, hashtag = create.object.tag

      expect(mention).to be_a(ActivityStreams::Mention)
      expect(mention.href).to eq('https://example.org/users/bob')
      expect(mention.name).to eq('@bob@example.org')
      expect(hashtag).to be_a(ActivityStreams::Hashtag)
      expect(hashtag.href).to eq('https://example.com/tags/sunset')
      expect(hashtag.name).to eq('#sunset')
    end

    it 'round-trips to the same JSON' do
      expect(JSON.parse(create.to_json)).to eq(JSON.parse(json))
    end
  end
end
