RSpec.describe ActivityStreams::PropertyValue do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to PropertyValue' do
    expect(described_class.new.type).to eq('PropertyValue')
  end

  it 'is parsed from type PropertyValue' do
    expect(ActivityStreams.parse('type' => 'PropertyValue')).to be_a(described_class)
  end

  it 'serializes value alongside object properties' do
    property_value = described_class.new(name: 'Pronouns', value: 'she/her')

    expect(property_value.to_h).to eq(
      name:  'Pronouns',
      type:  'PropertyValue',
      value: 'she/her'
    )
  end

  it 'parses value' do
    property_value = ActivityStreams.parse('type' => 'PropertyValue', 'name' => 'Pronouns', 'value' => 'she/her')

    expect(property_value.name).to eq('Pronouns')
    expect(property_value.value).to eq('she/her')
    expect(property_value.additional_properties).to eq({})
  end
end
