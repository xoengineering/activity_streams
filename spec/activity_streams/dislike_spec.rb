RSpec.describe ActivityStreams::Dislike do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Dislike' do
    expect(described_class.new.type).to eq('Dislike')
  end

  it 'is parsed from type Dislike' do
    expect(ActivityStreams.parse('type' => 'Dislike')).to be_a(described_class)
  end
end
