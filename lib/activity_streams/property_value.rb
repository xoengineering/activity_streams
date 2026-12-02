module ActivityStreams
  # A name/value pair, used for profile metadata fields in an actor's `attachment`.
  #
  # A Mastodon/Fediverse extension from schema.org (`schema:PropertyValue`).
  #
  # @see https://docs.joinmastodon.org/spec/activitypub/#PropertyValue
  class PropertyValue < Object
    TYPE = 'PropertyValue'.freeze

    def self.property_names
      super + %i[value]
    end

    def self.attributes_from hash, parser:
      super.merge(
        value: hash[:value]
      )
    end

    attr_reader :value

    def initialize value: nil, **object_attributes
      super(**object_attributes)

      @value = value
    end

    private

    def properties
      super.merge(
        value: value
      )
    end
  end
end
