RSpec.describe ActivityStreams::Tombstone do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Tombstone' do
    expect(described_class.new.type).to eq('Tombstone')
  end

  it 'is parsed from type Tombstone' do
    expect(ActivityStreams.parse('type' => 'Tombstone')).to be_a(described_class)
  end

  it 'serializes tombstone properties alongside object properties' do
    tombstone = described_class.new(
      deleted:     '2026-12-01T12:00:00Z',
      former_type: 'Note',
      id:          'https://example.com/notes/1'
    )

    expect(tombstone.to_h).to eq(
      deleted:    '2026-12-01T12:00:00Z',
      formerType: 'Note',
      id:         'https://example.com/notes/1',
      type:       'Tombstone'
    )
  end

  it 'parses tombstone properties' do
    tombstone = ActivityStreams.parse(
      'type'       => 'Tombstone',
      'deleted'    => '2026-12-01T12:00:00Z',
      'formerType' => 'Note'
    )

    expect(tombstone.deleted).to eq('2026-12-01T12:00:00Z')
    expect(tombstone.former_type).to eq('Note')
    expect(tombstone.additional_properties).to eq({})
  end
end
