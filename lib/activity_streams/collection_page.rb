module ActivityStreams
  # A distinct subset of the items in a Collection.
  #
  # The JSON `next` and `prev` properties are the Ruby attributes `next_page` and
  # `previous_page`, since `next` is a Ruby keyword.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-collectionpage
  class CollectionPage < Collection
    TYPE = 'CollectionPage'.freeze

    def self.property_names
      super + %i[
        next
        partOf
        prev
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        next_page:     parser.parse_value(hash[:next]),
        part_of:       parser.parse_value(hash[:partOf]),
        previous_page: parser.parse_value(hash[:prev])
      )
    end

    attr_reader :next_page,
                :part_of,
                :previous_page

    def initialize next_page: nil,
                   part_of: nil,
                   previous_page: nil,
                   **collection_attributes
      super(**collection_attributes)

      @next_page     = next_page
      @part_of       = part_of
      @previous_page = previous_page
    end

    private

    def properties
      super.merge(
        next:   next_page,
        partOf: part_of,
        prev:   previous_page
      )
    end
  end
end
