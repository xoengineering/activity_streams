RSpec.describe ActivityStreams::Document do
  it 'is an Object' do
    expect(described_class).to be < ActivityStreams::Object
  end

  it 'defaults type to Document' do
    expect(described_class.new.type).to eq('Document')
  end

  it 'is parsed from type Document' do
    expect(ActivityStreams.parse('type' => 'Document')).to be_a(described_class)
  end

  it 'serializes document properties alongside object properties' do
    document = described_class.new(
      blurhash:    'UBL_:rOpGG-oBUNG,qRj2so|=eE1w^n4S5NH',
      focal_point: [-0.5, 0.25],
      height:      600,
      media_type:  'image/png',
      url:         'https://example.com/media/1.png',
      width:       800
    )

    expect(document.to_h).to eq(
      blurhash:   'UBL_:rOpGG-oBUNG,qRj2so|=eE1w^n4S5NH',
      focalPoint: [-0.5, 0.25],
      height:     600,
      mediaType:  'image/png',
      type:       'Document',
      url:        'https://example.com/media/1.png',
      width:      800
    )
  end

  it 'parses document properties' do
    document = ActivityStreams.parse(
      'type'       => 'Document',
      'blurhash'   => 'UBL_:rOpGG-oBUNG,qRj2so|=eE1w^n4S5NH',
      'focalPoint' => [-0.5, 0.25],
      'height'     => 600,
      'width'      => 800
    )

    expect(document.blurhash).to eq('UBL_:rOpGG-oBUNG,qRj2so|=eE1w^n4S5NH')
    expect(document.focal_point).to eq([-0.5, 0.25])
    expect(document.height).to eq(600)
    expect(document.width).to eq(800)
    expect(document.additional_properties).to eq({})
  end
end
