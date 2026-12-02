module ActivityStreams
  # Base error class for all ActivityStreams errors
  class Error < StandardError; end

  # Raised when input can't be parsed as an ActivityStreams JSON object
  class ParseError < Error; end
end
