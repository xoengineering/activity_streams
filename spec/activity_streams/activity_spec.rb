RSpec.describe ActivityStreams::Activity do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Activity' do
    expect(described_class.new.type).to eq('Activity')
  end

  it 'serializes activity properties alongside object properties' do
    activity = described_class.new(
      actor:      'https://example.com/users/alice',
      id:         'https://example.com/activities/1',
      instrument: 'https://example.com/apps/1',
      object:     'https://example.com/objects/1',
      origin:     'https://example.com/collections/a',
      result:     'https://example.com/results/1',
      summary:    'Alice did a thing',
      target:     'https://example.com/collections/b'
    )

    expect(activity.to_h).to eq(
      actor:      'https://example.com/users/alice',
      id:         'https://example.com/activities/1',
      instrument: 'https://example.com/apps/1',
      object:     'https://example.com/objects/1',
      origin:     'https://example.com/collections/a',
      result:     'https://example.com/results/1',
      summary:    'Alice did a thing',
      target:     'https://example.com/collections/b',
      type:       'Activity'
    )
  end

  it 'parses activity properties and nested objects' do
    activity = ActivityStreams.parse(
      'type'   => 'Activity',
      'actor'  => 'https://example.com/users/alice',
      'object' => { 'type' => 'Object', 'id' => 'https://example.com/objects/1' },
      'target' => 'https://example.com/collections/b'
    )

    expect(activity).to be_a(described_class)
    expect(activity.actor).to eq('https://example.com/users/alice')
    expect(activity.object).to eq(ActivityStreams::Object.new(id: 'https://example.com/objects/1'))
    expect(activity.target).to eq('https://example.com/collections/b')
    expect(activity.additional_properties).to eq({})
  end
end
