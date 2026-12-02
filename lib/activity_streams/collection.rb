module ActivityStreams
  # An ordered or unordered set of Object or Link items.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-collection
  class Collection < Object
    TYPE = 'Collection'.freeze

    def self.property_names
      super + %i[
        current
        first
        items
        last
        totalItems
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        current:     parser.parse_value(hash[:current]),
        first:       parser.parse_value(hash[:first]),
        items:       parser.parse_value(hash[:items]),
        last:        parser.parse_value(hash[:last]),
        total_items: hash[:totalItems]
      )
    end

    attr_reader :current,
                :first,
                :items,
                :last,
                :total_items

    def initialize current: nil,
                   first: nil,
                   items: nil,
                   last: nil,
                   total_items: nil,
                   **object_attributes
      super(**object_attributes)

      @current     = current
      @first       = first
      @items       = items
      @last        = last
      @total_items = total_items
    end

    private

    def properties
      super.merge(
        current:    current,
        first:      first,
        items:      items,
        last:       last,
        totalItems: total_items
      )
    end
  end
end
