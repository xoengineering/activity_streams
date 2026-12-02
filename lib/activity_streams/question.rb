module ActivityStreams
  # A question being asked, such as a poll. Answer options go in either oneOf
  # (exclusive) or anyOf (inclusive). `votersCount` is a Mastodon extension.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-question
  class Question < IntransitiveActivity
    TYPE = 'Question'.freeze

    def self.property_names
      super + %i[
        anyOf
        closed
        oneOf
        votersCount
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        any_of:       parser.parse_value(hash[:anyOf]),
        closed:       parser.parse_value(hash[:closed]),
        one_of:       parser.parse_value(hash[:oneOf]),
        voters_count: hash[:votersCount]
      )
    end

    attr_reader :any_of,
                :closed,
                :one_of,
                :voters_count

    def initialize any_of: nil,
                   closed: nil,
                   one_of: nil,
                   voters_count: nil,
                   **activity_attributes
      super(**activity_attributes)

      @any_of       = any_of
      @closed       = closed
      @one_of       = one_of
      @voters_count = voters_count
    end

    private

    def properties
      super.merge(
        anyOf:       any_of,
        closed:      closed,
        oneOf:       one_of,
        votersCount: voters_count
      )
    end
  end
end
