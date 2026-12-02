require 'time'

module ActivityStreams
  # Converts property values into JSON-ready Ruby values.
  #
  # - Objects and Links become hashes (without their own `@context`)
  # - Times become ISO 8601 UTC strings
  # - Arrays and hashes are converted recursively
  # - Everything else passes through unchanged
  class Serializer
    def serialize value
      case value
      when Array                                          then value.map { serialize it }
      when Hash                                           then value.transform_values { serialize it }
      when ActivityStreams::Object, ActivityStreams::Link then value.to_h.except(:@context)
      when Time                                           then value.utc.iso8601
      else value
      end
    end
  end
end
