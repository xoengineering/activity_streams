module ActivityStreams
  # A logical or physical location.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-place
  class Place < Object
    TYPE = 'Place'.freeze

    def self.property_names
      super + %i[
        accuracy
        altitude
        latitude
        longitude
        radius
        units
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        accuracy:  hash[:accuracy],
        altitude:  hash[:altitude],
        latitude:  hash[:latitude],
        longitude: hash[:longitude],
        radius:    hash[:radius],
        units:     hash[:units]
      )
    end

    attr_reader :accuracy,
                :altitude,
                :latitude,
                :longitude,
                :radius,
                :units

    def initialize accuracy: nil,
                   altitude: nil,
                   latitude: nil,
                   longitude: nil,
                   radius: nil,
                   units: nil,
                   **object_attributes
      super(**object_attributes)

      @accuracy  = accuracy
      @altitude  = altitude
      @latitude  = latitude
      @longitude = longitude
      @radius    = radius
      @units     = units
    end

    private

    def properties
      super.merge(
        accuracy:  accuracy,
        altitude:  altitude,
        latitude:  latitude,
        longitude: longitude,
        radius:    radius,
        units:     units
      )
    end
  end
end
