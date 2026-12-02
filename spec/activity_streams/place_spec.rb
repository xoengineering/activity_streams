RSpec.describe ActivityStreams::Place do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Place' do
    expect(described_class.new.type).to eq('Place')
  end

  it 'is parsed from type Place' do
    expect(ActivityStreams.parse('type' => 'Place')).to be_a(described_class)
  end

  it 'serializes place properties alongside object properties' do
    place = described_class.new(
      accuracy:  94.5,
      altitude:  15.0,
      latitude:  36.75,
      longitude: 119.7667,
      name:      'Fresno Area',
      radius:    15,
      units:     'miles'
    )

    expect(place.to_h).to eq(
      accuracy:  94.5,
      altitude:  15.0,
      latitude:  36.75,
      longitude: 119.7667,
      name:      'Fresno Area',
      radius:    15,
      type:      'Place',
      units:     'miles'
    )
  end

  it 'parses place properties' do
    place = ActivityStreams.parse(
      'type'      => 'Place',
      'accuracy'  => 94.5,
      'altitude'  => 15.0,
      'latitude'  => 36.75,
      'longitude' => 119.7667,
      'radius'    => 15,
      'units'     => 'miles'
    )

    expect(place.accuracy).to eq(94.5)
    expect(place.altitude).to eq(15.0)
    expect(place.latitude).to eq(36.75)
    expect(place.longitude).to eq(119.7667)
    expect(place.radius).to eq(15)
    expect(place.units).to eq('miles')
    expect(place.additional_properties).to eq({})
  end
end
