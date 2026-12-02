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
require_relative 'activity_streams/follow'
require_relative 'activity_streams/accept'
require_relative 'activity_streams/tentative_accept'
require_relative 'activity_streams/reject'
require_relative 'activity_streams/tentative_reject'
require_relative 'activity_streams/like'
require_relative 'activity_streams/dislike'
require_relative 'activity_streams/announce'
require_relative 'activity_streams/undo'
require_relative 'activity_streams/add'
require_relative 'activity_streams/remove'
require_relative 'activity_streams/move'
require_relative 'activity_streams/ignore'
require_relative 'activity_streams/block'
require_relative 'activity_streams/flag'
require_relative 'activity_streams/join'
require_relative 'activity_streams/leave'
require_relative 'activity_streams/listen'
require_relative 'activity_streams/read'
require_relative 'activity_streams/view'
require_relative 'activity_streams/offer'
require_relative 'activity_streams/invite'
require_relative 'activity_streams/arrive'
require_relative 'activity_streams/travel'
require_relative 'activity_streams/question'
require_relative 'activity_streams/article'
require_relative 'activity_streams/event'
require_relative 'activity_streams/note'
require_relative 'activity_streams/place'
require_relative 'activity_streams/profile'
require_relative 'activity_streams/relationship'
require_relative 'activity_streams/tombstone'
require_relative 'activity_streams/document'
require_relative 'activity_streams/audio'
require_relative 'activity_streams/image'
require_relative 'activity_streams/page'
require_relative 'activity_streams/video'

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
