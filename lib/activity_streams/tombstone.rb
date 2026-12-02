module ActivityStreams
  # A content object that has been deleted.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-tombstone
  class Tombstone < Object
    TYPE = 'Tombstone'.freeze

    def self.property_names
      super + %i[
        deleted
        formerType
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        deleted:     hash[:deleted],
        former_type: hash[:formerType]
      )
    end

    attr_reader :deleted,
                :former_type

    def initialize deleted: nil,
                   former_type: nil,
                   **object_attributes
      super(**object_attributes)

      @deleted     = deleted
      @former_type = former_type
    end

    private

    def properties
      super.merge(
        deleted:    deleted,
        formerType: former_type
      )
    end
  end
end
