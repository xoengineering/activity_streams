RSpec.describe ActivityStreams::Join do
  it 'is an Activity' do
    expect(described_class).to be < ActivityStreams::Activity
  end

  it 'defaults type to Join' do
    expect(described_class.new.type).to eq('Join')
  end

  it 'is parsed from type Join' do
    expect(ActivityStreams.parse('type' => 'Join')).to be_a(described_class)
  end
end
