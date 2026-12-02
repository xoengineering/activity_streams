RSpec.describe ActivityStreams::Question do
  let(:poll_json) do
    {
      '@context'    => 'https://www.w3.org/ns/activitystreams',
      'id'          => 'https://example.com/users/alice/statuses/1',
      'type'        => 'Question',
      'content'     => '<p>Tabs or spaces?</p>',
      'endTime'     => '2026-12-03T00:00:00Z',
      'oneOf'       => [
        {
          'type'    => 'Note',
          'name'    => 'Tabs',
          'replies' => { 'type' => 'Collection', 'totalItems' => 3 }
        },
        {
          'type'    => 'Note',
          'name'    => 'Spaces',
          'replies' => { 'type' => 'Collection', 'totalItems' => 4 }
        }
      ],
      'votersCount' => 7
    }
  end

  it 'is an IntransitiveActivity' do
    expect(described_class).to be < ActivityStreams::IntransitiveActivity
  end

  it 'defaults type to Question' do
    expect(described_class.new.type).to eq('Question')
  end

  it 'is parsed from type Question' do
    expect(ActivityStreams.parse('type' => 'Question')).to be_a(described_class)
  end

  it 'serializes question properties alongside activity properties' do
    question = described_class.new(
      actor:        'https://example.com/users/alice',
      any_of:       [
        ActivityStreams::Object.new(name: 'Red', type: 'Note'),
        ActivityStreams::Object.new(name: 'Blue', type: 'Note')
      ],
      closed:       '2026-12-03T00:00:00Z',
      id:           'https://example.com/questions/1',
      voters_count: 2
    )

    expect(question.to_h).to eq(
      actor:       'https://example.com/users/alice',
      anyOf:       [
        { name: 'Red', type: 'Note' },
        { name: 'Blue', type: 'Note' }
      ],
      closed:      '2026-12-03T00:00:00Z',
      id:          'https://example.com/questions/1',
      type:        'Question',
      votersCount: 2
    )
  end

  it 'serializes oneOf' do
    question = described_class.new(one_of: [ActivityStreams::Object.new(name: 'Yes', type: 'Note')])

    expect(question.to_h).to eq(
      oneOf: [{ name: 'Yes', type: 'Note' }],
      type:  'Question'
    )
  end

  it 'parses a Mastodon-style poll' do
    question = ActivityStreams.parse(poll_json)

    expect(question).to be_a(described_class)
    expect(question.content).to eq('<p>Tabs or spaces?</p>')
    expect(question.end_time).to eq('2026-12-03T00:00:00Z')
    expect(question.voters_count).to eq(7)
    expect(question.any_of).to be_nil
    expect(question.closed).to be_nil
    expect(question.one_of.map(&:name)).to eq(%w[Tabs Spaces])
    expect(question.one_of.map(&:type)).to eq(%w[Note Note])
    expect(question.one_of.first.replies.type).to eq('Collection')
    expect(question.one_of.first.replies.additional_properties).to eq(totalItems: 3)
    expect(question.additional_properties).to eq({})
  end

  it 'round-trips a Mastodon-style poll to the same JSON' do
    question = ActivityStreams.parse(poll_json)

    expect(JSON.parse(question.to_json)).to eq(poll_json)
  end
end
