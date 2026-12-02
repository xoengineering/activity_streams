RSpec.describe ActivityStreams::Parser do
  context 'with a Mastodon Person' do
    subject(:person) { described_class.new.parse(json) }

    let(:json) { fixture 'mastodon/person.json' }

    it 'parses a Person with ActivityPub properties' do
      expect(person).to be_a(ActivityStreams::Person)
      expect(person.preferred_username).to eq('alice')
      expect(person.inbox).to eq('https://example.com/users/alice/inbox')
      expect(person.outbox).to eq('https://example.com/users/alice/outbox')
      expect(person.followers).to eq('https://example.com/users/alice/followers')
      expect(person.following).to eq('https://example.com/users/alice/following')
      expect(person.endpoints).to eq(sharedInbox: 'https://example.com/inbox')
    end

    it 'parses Mastodon actor properties' do
      expect(person.discoverable).to be(true)
      expect(person.featured).to eq('https://example.com/users/alice/collections/featured')
      expect(person.featured_tags).to eq('https://example.com/users/alice/collections/tags')
      expect(person.indexable).to be(true)
      expect(person.manually_approves_followers).to be(false)
      expect(person.memorial).to be(false)
      expect(person.additional_properties).to eq({})
    end

    it 'keeps publicKey as a plain hash' do
      expect(person.public_key).to eq(
        id:           'https://example.com/users/alice#main-key',
        owner:        'https://example.com/users/alice',
        publicKeyPem: "-----BEGIN PUBLIC KEY-----\n" \
                      "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAexampleexampleexample\n" \
                      "exampleexampleexampleexampleexampleexampleexampleexampleexample\n" \
                      "-----END PUBLIC KEY-----\n"
      )
    end

    it 'parses icon and image as Images' do
      expect(person.icon).to be_a(ActivityStreams::Image)
      expect(person.icon.media_type).to eq('image/png')
      expect(person.image).to be_a(ActivityStreams::Image)
      expect(person.image.media_type).to eq('image/jpeg')
    end

    it 'parses the tag as an Emoji' do
      emoji = person.tag.first

      expect(emoji).to be_a(ActivityStreams::Emoji)
      expect(emoji.name).to eq(':blobcat:')
      expect(emoji.icon).to be_a(ActivityStreams::Image)
    end

    it 'parses the attachments as PropertyValues' do
      expect(person.attachment).to all(be_a(ActivityStreams::PropertyValue))
      expect(person.attachment.map(&:name)).to eq(%w[Website Pronouns])
      expect(person.attachment.last.value).to eq('she/her')
    end

    it 'round-trips to the same JSON' do
      expect(JSON.parse(person.to_json)).to eq(JSON.parse(json))
    end
  end
end
