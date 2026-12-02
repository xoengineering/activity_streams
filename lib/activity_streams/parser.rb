require 'json'

module ActivityStreams
  # Parses ActivityStreams JSON into ActivityStreams objects.
  #
  # The `type` property picks the class. Unknown types become ActivityStreams::Object
  # with their `type` preserved.
  #
  # @example
  #   ActivityStreams::Parser.new.parse(json_string)
  class Parser
    # @param input [String, Hash] a JSON string, or a hash with string or symbol keys
    # @return [ActivityStreams::Object]
    # @raise [ParseError] if the input isn't a JSON object
    def parse input
      hash = normalize input

      build hash
    end

    # Parse a property value: typed hashes become objects, arrays are parsed item by item,
    # everything else is returned unchanged.
    def parse_value value
      case value
      when Array then value.map { parse_value it }
      when Hash  then value.key?(:type) ? build(value) : value
      else value
      end
    end

    private

    def build hash
      class_for(hash[:type]).from_h hash, parser: self
    end

    # `type` may be a string or an array of strings. The first known type wins.
    def class_for type
      Array(type).each do |name|
        klass = class_named name
        return klass if klass
      end

      ActivityStreams::Object
    end

    def class_named name
      case name
      when 'Accept'                then ActivityStreams::Accept
      when 'Activity'              then ActivityStreams::Activity
      when 'Add'                   then ActivityStreams::Add
      when 'Announce'              then ActivityStreams::Announce
      when 'Application'           then ActivityStreams::Application
      when 'Arrive'                then ActivityStreams::Arrive
      when 'Article'               then ActivityStreams::Article
      when 'Audio'                 then ActivityStreams::Audio
      when 'Block'                 then ActivityStreams::Block
      when 'Collection'            then ActivityStreams::Collection
      when 'CollectionPage'        then ActivityStreams::CollectionPage
      when 'Create'                then ActivityStreams::Create
      when 'Delete'                then ActivityStreams::Delete
      when 'Dislike'               then ActivityStreams::Dislike
      when 'Document'              then ActivityStreams::Document
      when 'Emoji'                 then ActivityStreams::Emoji
      when 'Event'                 then ActivityStreams::Event
      when 'Flag'                  then ActivityStreams::Flag
      when 'Follow'                then ActivityStreams::Follow
      when 'Group'                 then ActivityStreams::Group
      when 'Hashtag'               then ActivityStreams::Hashtag
      when 'Ignore'                then ActivityStreams::Ignore
      when 'Image'                 then ActivityStreams::Image
      when 'IntransitiveActivity'  then ActivityStreams::IntransitiveActivity
      when 'Invite'                then ActivityStreams::Invite
      when 'Join'                  then ActivityStreams::Join
      when 'Leave'                 then ActivityStreams::Leave
      when 'Like'                  then ActivityStreams::Like
      when 'Link'                  then ActivityStreams::Link
      when 'Listen'                then ActivityStreams::Listen
      when 'Mention'               then ActivityStreams::Mention
      when 'Move'                  then ActivityStreams::Move
      when 'Note'                  then ActivityStreams::Note
      when 'Object'                then ActivityStreams::Object
      when 'Offer'                 then ActivityStreams::Offer
      when 'OrderedCollection'     then ActivityStreams::OrderedCollection
      when 'OrderedCollectionPage' then ActivityStreams::OrderedCollectionPage
      when 'Organization'          then ActivityStreams::Organization
      when 'Page'                  then ActivityStreams::Page
      when 'Person'                then ActivityStreams::Person
      when 'Place'                 then ActivityStreams::Place
      when 'Profile'               then ActivityStreams::Profile
      when 'PropertyValue'         then ActivityStreams::PropertyValue
      when 'Question'              then ActivityStreams::Question
      when 'Read'                  then ActivityStreams::Read
      when 'Reject'                then ActivityStreams::Reject
      when 'Relationship'          then ActivityStreams::Relationship
      when 'Remove'                then ActivityStreams::Remove
      when 'Service'               then ActivityStreams::Service
      when 'TentativeAccept'       then ActivityStreams::TentativeAccept
      when 'TentativeReject'       then ActivityStreams::TentativeReject
      when 'Tombstone'             then ActivityStreams::Tombstone
      when 'Travel'                then ActivityStreams::Travel
      when 'Undo'                  then ActivityStreams::Undo
      when 'Update'                then ActivityStreams::Update
      when 'Video'                 then ActivityStreams::Video
      when 'View'                  then ActivityStreams::View
      end
    end

    def normalize input
      hash = case input
             when String then parse_json input
             when Hash   then deep_symbolize_keys input
             end

      raise ParseError, "Expected a JSON object, got #{input.class}" unless hash.is_a?(Hash)

      hash
    end

    def parse_json string
      JSON.parse string, symbolize_names: true
    rescue JSON::ParserError => e
      raise ParseError, "Invalid JSON: #{e.message}"
    end

    def deep_symbolize_keys value
      case value
      when Array then value.map { deep_symbolize_keys it }
      when Hash  then value.to_h { |key, item| [key.to_sym, deep_symbolize_keys(item)] }
      else value
      end
    end
  end
end
