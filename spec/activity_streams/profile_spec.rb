RSpec.describe ActivityStreams::Profile do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Profile' do
    expect(described_class.new.type).to eq('Profile')
  end

  it 'is parsed from type Profile' do
    expect(ActivityStreams.parse('type' => 'Profile')).to be_a(described_class)
  end

  it 'serializes describes' do
    profile = described_class.new(describes: ActivityStreams::Object.new(name: 'Alice', type: 'Person'))

    expect(profile.to_h).to eq(
      describes: { name: 'Alice', type: 'Person' },
      type:      'Profile'
    )
  end

  it 'parses describes as a nested object' do
    profile = ActivityStreams.parse(
      'type'      => 'Profile',
      'describes' => { 'type' => 'Person', 'name' => 'Alice' }
    )

    expect(profile.describes).to eq(ActivityStreams::Object.new(name: 'Alice', type: 'Person'))
    expect(profile.additional_properties).to eq({})
  end
end
