require_relative 'activity_streams/version'
require_relative 'activity_streams/errors'
require_relative 'activity_streams/serializer'
require_relative 'activity_streams/parser'
require_relative 'activity_streams/object'
require_relative 'activity_streams/link'
require_relative 'activity_streams/activity'
require_relative 'activity_streams/intransitive_activity'
require_relative 'activity_streams/create'
require_relative 'activity_streams/update'
require_relative 'activity_streams/delete'

module ActivityStreams
  # Parse ActivityStreams JSON into an ActivityStreams object.
  #
  # @param input [String, Hash] a JSON string, or a hash with string or symbol keys
  # @return [ActivityStreams::Object]
  # @raise [ParseError] if the input isn't a JSON object
  def self.parse input
    Parser.new.parse input
  end
end
