module ActivityStreams
  # A content object that describes another object, typically an actor.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-profile
  class Profile < Object
    TYPE = 'Profile'.freeze

    def self.property_names
      super + %i[describes]
    end

    def self.attributes_from hash, parser:
      super.merge(
        describes: parser.parse_value(hash[:describes])
      )
    end

    attr_reader :describes

    def initialize describes: nil, **object_attributes
      super(**object_attributes)

      @describes = describes
    end

    private

    def properties
      super.merge(
        describes: describes
      )
    end
  end
end
