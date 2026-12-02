module ActivityStreams
  # An ordered subset of the items in an OrderedCollection.
  #
  # The spec makes this both an OrderedCollection and a CollectionPage. Ruby has
  # single inheritance, so it subclasses OrderedCollection and repeats
  # CollectionPage's properties here.
  #
  # The JSON `next` and `prev` properties are the Ruby attributes `next_page` and
  # `previous_page`, since `next` is a Ruby keyword.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-orderedcollectionpage
  class OrderedCollectionPage < OrderedCollection
    TYPE = 'OrderedCollectionPage'.freeze

    def self.property_names
      super + %i[
        next
        partOf
        prev
        startIndex
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        next_page:     parser.parse_value(hash[:next]),
        part_of:       parser.parse_value(hash[:partOf]),
        previous_page: parser.parse_value(hash[:prev]),
        start_index:   hash[:startIndex]
      )
    end

    attr_reader :next_page,
                :part_of,
                :previous_page,
                :start_index

    def initialize next_page: nil,
                   part_of: nil,
                   previous_page: nil,
                   start_index: nil,
                   **ordered_collection_attributes
      super(**ordered_collection_attributes)

      @next_page     = next_page
      @part_of       = part_of
      @previous_page = previous_page
      @start_index   = start_index
    end

    private

    def properties
      super.merge(
        next:       next_page,
        partOf:     part_of,
        prev:       previous_page,
        startIndex: start_index
      )
    end
  end
end
