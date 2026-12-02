require 'json'

module ActivityStreams
  # The ActivityStreams 2.0 Object type, base of all non-Link types.
  #
  # Ruby attributes are snake_case. `#to_h` returns the JSON shape:
  # camelCase symbol keys, nils removed.
  #
  # `json_ld_context` holds the JSON-LD `@context`.
  # `context` is the ActivityStreams `context` property (e.g. a conversation).
  #
  # Unknown JSON properties are kept in `additional_properties` so they survive a round trip.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-object
  class Object
    TYPE = 'Object'.freeze

    # Build an object from a JSON-shaped hash with symbol keys.
    # Most callers want ActivityStreams.parse instead.
    #
    # @param hash [Hash] camelCase symbol keys
    # @param parser [Parser] used to parse nested values
    def self.from_h hash, parser: Parser.new
      new(**attributes_from(hash, parser:))
    end

    # JSON property names this class understands. Anything else goes in additional_properties.
    # Subclasses add their own with `super + [...]`.
    def self.property_names
      %i[
        @context
        attachment
        attributedTo
        audience
        bcc
        bto
        cc
        content
        contentMap
        context
        duration
        endTime
        generator
        icon
        id
        image
        inReplyTo
        likes
        location
        mediaType
        name
        nameMap
        preview
        published
        replies
        sensitive
        shares
        source
        startTime
        summary
        summaryMap
        tag
        to
        type
        updated
        url
      ]
    end

    # Keyword arguments for `new`, read from a JSON-shaped hash.
    # Subclasses add their own with `super.merge(...)`.
    def self.attributes_from hash, parser:
      {
        additional_properties: hash.except(*property_names),
        attachment:            parser.parse_value(hash[:attachment]),
        attributed_to:         parser.parse_value(hash[:attributedTo]),
        audience:              parser.parse_value(hash[:audience]),
        bcc:                   parser.parse_value(hash[:bcc]),
        bto:                   parser.parse_value(hash[:bto]),
        cc:                    parser.parse_value(hash[:cc]),
        content:               hash[:content],
        content_map:           hash[:contentMap],
        context:               parser.parse_value(hash[:context]),
        duration:              hash[:duration],
        end_time:              hash[:endTime],
        generator:             parser.parse_value(hash[:generator]),
        icon:                  parser.parse_value(hash[:icon]),
        id:                    hash[:id],
        image:                 parser.parse_value(hash[:image]),
        in_reply_to:           parser.parse_value(hash[:inReplyTo]),
        json_ld_context:       hash[:@context],
        likes:                 parser.parse_value(hash[:likes]),
        location:              parser.parse_value(hash[:location]),
        media_type:            hash[:mediaType],
        name:                  hash[:name],
        name_map:              hash[:nameMap],
        preview:               parser.parse_value(hash[:preview]),
        published:             hash[:published],
        replies:               parser.parse_value(hash[:replies]),
        sensitive:             hash[:sensitive],
        shares:                parser.parse_value(hash[:shares]),
        source:                hash[:source],
        start_time:            hash[:startTime],
        summary:               hash[:summary],
        summary_map:           hash[:summaryMap],
        tag:                   parser.parse_value(hash[:tag]),
        to:                    parser.parse_value(hash[:to]),
        type:                  hash[:type] || self::TYPE,
        updated:               hash[:updated],
        url:                   parser.parse_value(hash[:url])
      }
    end

    attr_reader :additional_properties,
                :attachment,
                :attributed_to,
                :audience,
                :bcc,
                :bto,
                :cc,
                :content,
                :content_map,
                :context,
                :duration,
                :end_time,
                :generator,
                :icon,
                :id,
                :image,
                :in_reply_to,
                :json_ld_context,
                :likes,
                :location,
                :media_type,
                :name,
                :name_map,
                :preview,
                :published,
                :replies,
                :sensitive,
                :shares,
                :source,
                :start_time,
                :summary,
                :summary_map,
                :tag,
                :to,
                :type,
                :updated,
                :url

    def initialize additional_properties: {},
                   attachment: nil,
                   attributed_to: nil,
                   audience: nil,
                   bcc: nil,
                   bto: nil,
                   cc: nil,
                   content: nil,
                   content_map: nil,
                   context: nil,
                   duration: nil,
                   end_time: nil,
                   generator: nil,
                   icon: nil,
                   id: nil,
                   image: nil,
                   in_reply_to: nil,
                   json_ld_context: nil,
                   likes: nil,
                   location: nil,
                   media_type: nil,
                   name: nil,
                   name_map: nil,
                   preview: nil,
                   published: nil,
                   replies: nil,
                   sensitive: nil,
                   shares: nil,
                   source: nil,
                   start_time: nil,
                   summary: nil,
                   summary_map: nil,
                   tag: nil,
                   to: nil,
                   type: self.class::TYPE,
                   updated: nil,
                   url: nil
      @additional_properties = additional_properties
      @attachment            = attachment
      @attributed_to         = attributed_to
      @audience              = audience
      @bcc                   = bcc
      @bto                   = bto
      @cc                    = cc
      @content               = content
      @content_map           = content_map
      @context               = context
      @duration              = duration
      @end_time              = end_time
      @generator             = generator
      @icon                  = icon
      @id                    = id
      @image                 = image
      @in_reply_to           = in_reply_to
      @json_ld_context       = json_ld_context
      @likes                 = likes
      @location              = location
      @media_type            = media_type
      @name                  = name
      @name_map              = name_map
      @preview               = preview
      @published             = published
      @replies               = replies
      @sensitive             = sensitive
      @shares                = shares
      @source                = source
      @start_time            = start_time
      @summary               = summary
      @summary_map           = summary_map
      @tag                   = tag
      @to                    = to
      @type                  = type
      @updated               = updated
      @url                   = url
    end

    # Additional properties keep their nils (they're written back as given).
    def to_h
      serialized_additional_properties = additional_properties.transform_values { serializer.serialize it }

      leading_properties
        .merge(properties.sort.to_h)
        .transform_values { serializer.serialize it }
        .compact
        .merge(serialized_additional_properties)
    end

    def to_json(*)
      to_h.to_json(*)
    end

    def == other
      other.class == self.class && other.to_h == to_h
    end
    alias eql? ==

    def hash = to_h.hash

    private

    def leading_properties
      {
        '@context': json_ld_context,
        id:         id,
        type:       type
      }
    end

    # JSON property names and values, excluding @context, id, and type.
    # Subclasses add their own with `super.merge(...)`.
    def properties
      {
        attachment:   attachment,
        attributedTo: attributed_to,
        audience:     audience,
        bcc:          bcc,
        bto:          bto,
        cc:           cc,
        content:      content,
        contentMap:   content_map,
        context:      context,
        duration:     duration,
        endTime:      end_time,
        generator:    generator,
        icon:         icon,
        image:        image,
        inReplyTo:    in_reply_to,
        likes:        likes,
        location:     location,
        mediaType:    media_type,
        name:         name,
        nameMap:      name_map,
        preview:      preview,
        published:    published,
        replies:      replies,
        sensitive:    sensitive,
        shares:       shares,
        source:       source,
        startTime:    start_time,
        summary:      summary,
        summaryMap:   summary_map,
        tag:          tag,
        to:           to,
        updated:      updated,
        url:          url
      }
    end

    def serializer = Serializer.new
  end
end
