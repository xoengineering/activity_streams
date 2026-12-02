RSpec.describe ActivityStreams::Relationship do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Relationship' do
    expect(described_class.new.type).to eq('Relationship')
  end

  it 'is parsed from type Relationship' do
    expect(ActivityStreams.parse('type' => 'Relationship')).to be_a(described_class)
  end

  it 'serializes relationship properties alongside object properties' do
    relationship = described_class.new(
      object:       'https://example.com/users/bob',
      relationship: 'http://purl.org/vocab/relationship/acquaintanceOf',
      subject:      'https://example.com/users/alice',
      summary:      'Alice is an acquaintance of Bob'
    )

    expect(relationship.to_h).to eq(
      object:       'https://example.com/users/bob',
      relationship: 'http://purl.org/vocab/relationship/acquaintanceOf',
      subject:      'https://example.com/users/alice',
      summary:      'Alice is an acquaintance of Bob',
      type:         'Relationship'
    )
  end

  it 'parses relationship properties and nested objects' do
    relationship = ActivityStreams.parse(
      'type'         => 'Relationship',
      'object'       => { 'type' => 'Person', 'name' => 'Bob' },
      'relationship' => 'http://purl.org/vocab/relationship/acquaintanceOf',
      'subject'      => { 'type' => 'Person', 'name' => 'Alice' }
    )

    expect(relationship.object).to eq(ActivityStreams::Object.new(name: 'Bob', type: 'Person'))
    expect(relationship.relationship).to eq('http://purl.org/vocab/relationship/acquaintanceOf')
    expect(relationship.subject).to eq(ActivityStreams::Object.new(name: 'Alice', type: 'Person'))
    expect(relationship.additional_properties).to eq({})
  end
end
