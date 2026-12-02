require_relative 'lib/activity_streams/version'

Gem::Specification.new do |spec|
  spec.name     = 'activity_streams'
  spec.version  = ActivityStreams::VERSION
  spec.authors  = ['Shane Becker']
  spec.email    = ['veganstraightedge@gmail.com']
  spec.homepage = 'https://github.com/xoengineering/activity_streams'

  spec.summary     = 'ActivityStreams 2.0 object model for the Fediverse'
  spec.description = <<~DESCRIPTION
    Pure Ruby ActivityStreams 2.0 object model: Objects, Links, Activities, Actors, and Collections.
    Parse ActivityStreams JSON into Ruby objects and serialize them back.
    Includes the Mastodon extensions that are de facto required for Fediverse interop.
  DESCRIPTION

  spec.license = 'MIT'

  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri']   = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.required_ruby_version             = '>= 4.0.0'

  spec.files = Dir.glob(
    %w[
      lib/**/*.rb
      CHANGELOG.md
      LICENSE.md
      README.md
    ]
  ).reject { File.directory? it }

  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{\Aexe/}) { File.basename it }
  spec.require_paths = ['lib']
end
