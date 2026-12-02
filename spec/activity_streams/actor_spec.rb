RSpec.describe ActivityStreams::Actor do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Actor' do
    expect(described_class.new.type).to eq('Actor')
  end

  it 'is not parsed from type Actor, which is not an ActivityStreams type' do
    object = ActivityStreams.parse('type' => 'Actor')

    expect(object).not_to be_a(described_class)
    expect(object.type).to eq('Actor')
  end

  it 'serializes actor properties alongside object properties' do
    actor = described_class.new(
      also_known_as:               ['https://example.org/users/alice'],
      attribution_domains:         ['example.com'],
      discoverable:                true,
      endpoints:                   { sharedInbox: 'https://example.com/inbox' },
      featured:                    'https://example.com/users/alice/collections/featured',
      featured_tags:               'https://example.com/users/alice/collections/tags',
      followers:                   'https://example.com/users/alice/followers',
      following:                   'https://example.com/users/alice/following',
      inbox:                       'https://example.com/users/alice/inbox',
      indexable:                   false,
      liked:                       'https://example.com/users/alice/liked',
      manually_approves_followers: false,
      memorial:                    false,
      moved_to:                    'https://example.org/users/alice',
      outbox:                      'https://example.com/users/alice/outbox',
      preferred_username:          'alice',
      public_key:                  { id: 'https://example.com/users/alice#main-key' },
      streams:                     ['https://example.com/users/alice/streams/1'],
      suspended:                   false
    )

    expect(actor.to_h).to eq(
      alsoKnownAs:               ['https://example.org/users/alice'],
      attributionDomains:        ['example.com'],
      discoverable:              true,
      endpoints:                 { sharedInbox: 'https://example.com/inbox' },
      featured:                  'https://example.com/users/alice/collections/featured',
      featuredTags:              'https://example.com/users/alice/collections/tags',
      followers:                 'https://example.com/users/alice/followers',
      following:                 'https://example.com/users/alice/following',
      inbox:                     'https://example.com/users/alice/inbox',
      indexable:                 false,
      liked:                     'https://example.com/users/alice/liked',
      manuallyApprovesFollowers: false,
      memorial:                  false,
      movedTo:                   'https://example.org/users/alice',
      outbox:                    'https://example.com/users/alice/outbox',
      preferredUsername:         'alice',
      publicKey:                 { id: 'https://example.com/users/alice#main-key' },
      streams:                   ['https://example.com/users/alice/streams/1'],
      suspended:                 false,
      type:                      'Actor'
    )
  end

  it 'reads actor properties from a hash' do
    hash = {
      type:                      'Actor',
      alsoKnownAs:               ['https://example.org/users/alice'],
      attributionDomains:        ['example.com'],
      discoverable:              true,
      endpoints:                 { sharedInbox: 'https://example.com/inbox' },
      featured:                  { type: 'OrderedCollection', id: 'https://example.com/users/alice/collections/featured' },
      featuredTags:              'https://example.com/users/alice/collections/tags',
      followers:                 'https://example.com/users/alice/followers',
      following:                 'https://example.com/users/alice/following',
      inbox:                     'https://example.com/users/alice/inbox',
      indexable:                 false,
      liked:                     'https://example.com/users/alice/liked',
      manuallyApprovesFollowers: true,
      memorial:                  false,
      movedTo:                   'https://example.org/users/alice',
      outbox:                    'https://example.com/users/alice/outbox',
      preferredUsername:         'alice',
      publicKey:                 { id: 'https://example.com/users/alice#main-key' },
      streams:                   ['https://example.com/users/alice/streams/1'],
      suspended:                 false
    }

    actor = described_class.from_h hash

    expect(actor.also_known_as).to eq(['https://example.org/users/alice'])
    expect(actor.attribution_domains).to eq(['example.com'])
    expect(actor.discoverable).to be(true)
    expect(actor.endpoints).to eq(sharedInbox: 'https://example.com/inbox')
    expect(actor.featured).to eq(ActivityStreams::OrderedCollection.new(id: 'https://example.com/users/alice/collections/featured'))
    expect(actor.featured_tags).to eq('https://example.com/users/alice/collections/tags')
    expect(actor.followers).to eq('https://example.com/users/alice/followers')
    expect(actor.following).to eq('https://example.com/users/alice/following')
    expect(actor.inbox).to eq('https://example.com/users/alice/inbox')
    expect(actor.indexable).to be(false)
    expect(actor.liked).to eq('https://example.com/users/alice/liked')
    expect(actor.manually_approves_followers).to be(true)
    expect(actor.memorial).to be(false)
    expect(actor.moved_to).to eq('https://example.org/users/alice')
    expect(actor.outbox).to eq('https://example.com/users/alice/outbox')
    expect(actor.preferred_username).to eq('alice')
    expect(actor.public_key).to eq(id: 'https://example.com/users/alice#main-key')
    expect(actor.streams).to eq(['https://example.com/users/alice/streams/1'])
    expect(actor.suspended).to be(false)
    expect(actor.additional_properties).to eq({})
  end
end
