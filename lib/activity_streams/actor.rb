module ActivityStreams
  # Abstract base for the actor types (Application, Group, Organization, Person, Service).
  #
  # "Actor" is not itself an ActivityStreams type, so the parser never builds one:
  # JSON with `"type": "Actor"` parses as a plain Object.
  #
  # Properties come from:
  # - ActivityPub: endpoints, followers, following, inbox, liked, outbox, preferredUsername, streams
  # - the W3C Security vocabulary: publicKey
  # - Mastodon extensions: alsoKnownAs, attributionDomains, discoverable, featured,
  #   featuredTags, indexable, manuallyApprovesFollowers, memorial, movedTo, suspended
  #
  # @see https://www.w3.org/TR/activitypub/#actor-objects
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#actor-types
  class Actor < Object
    TYPE = 'Actor'.freeze

    def self.property_names
      super + %i[
        alsoKnownAs
        attributionDomains
        discoverable
        endpoints
        featured
        featuredTags
        followers
        following
        inbox
        indexable
        liked
        manuallyApprovesFollowers
        memorial
        movedTo
        outbox
        preferredUsername
        publicKey
        streams
        suspended
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        also_known_as:               parser.parse_value(hash[:alsoKnownAs]),
        attribution_domains:         hash[:attributionDomains],
        discoverable:                hash[:discoverable],
        endpoints:                   parser.parse_value(hash[:endpoints]),
        featured:                    parser.parse_value(hash[:featured]),
        featured_tags:               parser.parse_value(hash[:featuredTags]),
        followers:                   parser.parse_value(hash[:followers]),
        following:                   parser.parse_value(hash[:following]),
        inbox:                       parser.parse_value(hash[:inbox]),
        indexable:                   hash[:indexable],
        liked:                       parser.parse_value(hash[:liked]),
        manually_approves_followers: hash[:manuallyApprovesFollowers],
        memorial:                    hash[:memorial],
        moved_to:                    parser.parse_value(hash[:movedTo]),
        outbox:                      parser.parse_value(hash[:outbox]),
        preferred_username:          hash[:preferredUsername],
        public_key:                  parser.parse_value(hash[:publicKey]),
        streams:                     parser.parse_value(hash[:streams]),
        suspended:                   hash[:suspended]
      )
    end

    attr_reader :also_known_as,
                :attribution_domains,
                :discoverable,
                :endpoints,
                :featured,
                :featured_tags,
                :followers,
                :following,
                :inbox,
                :indexable,
                :liked,
                :manually_approves_followers,
                :memorial,
                :moved_to,
                :outbox,
                :preferred_username,
                :public_key,
                :streams,
                :suspended

    def initialize also_known_as: nil,
                   attribution_domains: nil,
                   discoverable: nil,
                   endpoints: nil,
                   featured: nil,
                   featured_tags: nil,
                   followers: nil,
                   following: nil,
                   inbox: nil,
                   indexable: nil,
                   liked: nil,
                   manually_approves_followers: nil,
                   memorial: nil,
                   moved_to: nil,
                   outbox: nil,
                   preferred_username: nil,
                   public_key: nil,
                   streams: nil,
                   suspended: nil,
                   **object_attributes
      super(**object_attributes)

      @also_known_as               = also_known_as
      @attribution_domains         = attribution_domains
      @discoverable                = discoverable
      @endpoints                   = endpoints
      @featured                    = featured
      @featured_tags               = featured_tags
      @followers                   = followers
      @following                   = following
      @inbox                       = inbox
      @indexable                   = indexable
      @liked                       = liked
      @manually_approves_followers = manually_approves_followers
      @memorial                    = memorial
      @moved_to                    = moved_to
      @outbox                      = outbox
      @preferred_username          = preferred_username
      @public_key                  = public_key
      @streams                     = streams
      @suspended                   = suspended
    end

    private

    def properties
      super.merge(
        alsoKnownAs:               also_known_as,
        attributionDomains:        attribution_domains,
        discoverable:              discoverable,
        endpoints:                 endpoints,
        featured:                  featured,
        featuredTags:              featured_tags,
        followers:                 followers,
        following:                 following,
        inbox:                     inbox,
        indexable:                 indexable,
        liked:                     liked,
        manuallyApprovesFollowers: manually_approves_followers,
        memorial:                  memorial,
        movedTo:                   moved_to,
        outbox:                    outbox,
        preferredUsername:         preferred_username,
        publicKey:                 public_key,
        streams:                   streams,
        suspended:                 suspended
      )
    end
  end
end
