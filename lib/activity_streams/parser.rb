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
      when 'Accept'               then ActivityStreams::Accept
      when 'Activity'             then ActivityStreams::Activity
      when 'Add'                  then ActivityStreams::Add
      when 'Announce'             then ActivityStreams::Announce
      when 'Block'                then ActivityStreams::Block
      when 'Create'               then ActivityStreams::Create
      when 'Delete'               then ActivityStreams::Delete
      when 'Dislike'              then ActivityStreams::Dislike
      when 'Flag'                 then ActivityStreams::Flag
      when 'Follow'               then ActivityStreams::Follow
      when 'Ignore'               then ActivityStreams::Ignore
      when 'IntransitiveActivity' then ActivityStreams::IntransitiveActivity
      when 'Like'                 then ActivityStreams::Like
      when 'Link'                 then ActivityStreams::Link
      when 'Move'                 then ActivityStreams::Move
      when 'Object'               then ActivityStreams::Object
      when 'Reject'               then ActivityStreams::Reject
      when 'Remove'               then ActivityStreams::Remove
      when 'TentativeAccept'      then ActivityStreams::TentativeAccept
      when 'TentativeReject'      then ActivityStreams::TentativeReject
      when 'Undo'                 then ActivityStreams::Undo
      when 'Update'               then ActivityStreams::Update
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
