RSpec.describe ActivityStreams::Context do
  it 'has the ActivityStreams context URI' do
    expect(described_class::ACTIVITY_STREAMS).to eq('https://www.w3.org/ns/activitystreams')
  end

  it 'has the Security vocabulary context URI' do
    expect(described_class::SECURITY).to eq('https://w3id.org/security/v1')
  end

  it 'has the Mastodon extension terms' do
    expect(described_class::MASTODON_EXTENSIONS.keys).to eq(
      %w[
        manuallyApprovesFollowers
        sensitive
        Hashtag
        movedTo
        alsoKnownAs
        toot
        Emoji
        featured
        featuredTags
        schema
        PropertyValue
        value
        ostatus
        atomUri
        inReplyToAtomUri
        conversation
        focalPoint
        blurhash
        discoverable
        indexable
        memorial
        votersCount
        suspended
        attributionDomains
      ]
    )
  end

  it 'maps Mastodon extension terms to their JSON-LD definitions' do
    extensions = described_class::MASTODON_EXTENSIONS

    expect(extensions['toot']).to eq('http://joinmastodon.org/ns#')
    expect(extensions['Emoji']).to eq('toot:Emoji')
    expect(extensions['movedTo']).to eq('@id' => 'as:movedTo', '@type' => '@id')
    expect(extensions['focalPoint']).to eq('@container' => '@list', '@id' => 'toot:focalPoint')
    expect(extensions['PropertyValue']).to eq('schema:PropertyValue')
    expect(extensions['attributionDomains']).to eq('@id' => 'toot:attributionDomains', '@type' => '@id')
  end

  it 'combines them into the Mastodon context' do
    expect(described_class::MASTODON).to eq(
      [
        'https://www.w3.org/ns/activitystreams',
        'https://w3id.org/security/v1',
        described_class::MASTODON_EXTENSIONS
      ]
    )
  end

  it 'freezes every constant, including nested term definitions' do
    expect(described_class::ACTIVITY_STREAMS).to be_frozen
    expect(described_class::SECURITY).to be_frozen
    expect(described_class::MASTODON).to be_frozen
    expect(described_class::MASTODON_EXTENSIONS).to be_frozen
    expect(described_class::MASTODON_EXTENSIONS.values).to all(be_frozen)
    expect(described_class::MASTODON_EXTENSIONS['movedTo'].values).to all(be_frozen)
  end

  it 'serializes as an object\'s @context' do
    object = ActivityStreams::Note.new(json_ld_context: described_class::MASTODON)

    expect(object.to_h[:@context]).to eq(described_class::MASTODON)
    expect(JSON.parse(object.to_json)['@context']).to eq(described_class::MASTODON)
  end
end
