RSpec.describe ActivityStreams::Error do
  it 'inherits from StandardError' do
    expect(described_class).to be < StandardError
  end

  describe ActivityStreams::ParseError do
    it 'inherits from ActivityStreams::Error' do
      expect(described_class).to be < ActivityStreams::Error
    end
  end
end
