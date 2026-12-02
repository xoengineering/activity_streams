module ActivityStreams
  # A Collection whose items are always strictly ordered, listed in `orderedItems`.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-orderedcollection
  class OrderedCollection < Collection
    TYPE = 'OrderedCollection'.freeze

    def self.property_names
      super + %i[orderedItems]
    end

    def self.attributes_from hash, parser:
      super.merge(
        ordered_items: parser.parse_value(hash[:orderedItems])
      )
    end

    attr_reader :ordered_items

    def initialize ordered_items: nil, **collection_attributes
      super(**collection_attributes)

      @ordered_items = ordered_items
    end

    private

    def properties
      super.merge(
        orderedItems: ordered_items
      )
    end
  end
end
