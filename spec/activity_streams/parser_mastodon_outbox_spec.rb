RSpec.describe ActivityStreams::Parser do
  context 'with a Mastodon outbox' do
    subject(:outbox) { described_class.new.parse(json) }

    let(:json) { fixture 'mastodon/outbox.json' }

    it 'parses an OrderedCollection' do
      expect(outbox).to be_a(ActivityStreams::OrderedCollection)
      expect(outbox.total_items).to eq(1234)
      expect(outbox.first).to eq('https://example.com/users/alice/outbox?page=true')
      expect(outbox.last).to eq('https://example.com/users/alice/outbox?min_id=0&page=true')
    end

    it 'round-trips to the same JSON' do
      expect(JSON.parse(outbox.to_json)).to eq(JSON.parse(json))
    end
  end

  context 'with a Mastodon outbox page' do
    subject(:page) { described_class.new.parse(json) }

    let(:json) { fixture 'mastodon/outbox_page.json' }

    it 'parses an OrderedCollectionPage' do
      expect(page).to be_a(ActivityStreams::OrderedCollectionPage)
      expect(page.next_page).to eq('https://example.com/users/alice/outbox?max_id=113571234567890100&page=true')
      expect(page.part_of).to eq('https://example.com/users/alice/outbox')
      expect(page.previous_page).to eq('https://example.com/users/alice/outbox?min_id=113571234567890123&page=true')
    end

    it 'parses a Create of a Note' do
      create = page.ordered_items.first

      expect(create).to be_a(ActivityStreams::Create)
      expect(create.object).to be_a(ActivityStreams::Note)
      expect(create.object.replies).to be_a(ActivityStreams::Collection)
      expect(create.object.replies.first).to be_a(ActivityStreams::CollectionPage)
    end

    it 'parses an Announce with a URI object' do
      announce = page.ordered_items.last

      expect(announce).to be_a(ActivityStreams::Announce)
      expect(announce.object).to eq('https://example.org/users/bob/statuses/987654321')
    end

    it 'round-trips to the same JSON' do
      expect(JSON.parse(page.to_json)).to eq(JSON.parse(json))
    end
  end
end
