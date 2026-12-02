module FixtureHelpers
  FIXTURES_PATH = File.expand_path('../fixtures', __dir__)

  # Read a fixture file's contents, e.g. `fixture 'mastodon/create_note.json'`.
  def fixture name
    File.read File.join(FIXTURES_PATH, name)
  end
end
