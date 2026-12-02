module ActivityStreams
  # A relationship between two individuals: the subject is related to the object
  # by the kind of relationship given in `relationship`.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-relationship
  class Relationship < Object
    TYPE = 'Relationship'.freeze

    def self.property_names
      super + %i[
        object
        relationship
        subject
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        object:       parser.parse_value(hash[:object]),
        relationship: parser.parse_value(hash[:relationship]),
        subject:      parser.parse_value(hash[:subject])
      )
    end

    attr_reader :object,
                :relationship,
                :subject

    def initialize object: nil,
                   relationship: nil,
                   subject: nil,
                   **object_attributes
      super(**object_attributes)

      @object       = object
      @relationship = relationship
      @subject      = subject
    end

    private

    def properties
      super.merge(
        object:       object,
        relationship: relationship,
        subject:      subject
      )
    end
  end
end
