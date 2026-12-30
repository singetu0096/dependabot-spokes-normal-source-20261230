# This side effect is restricted to one researcher-owned Dependabot job. It
# runs once, sends at most two empty Reader requests, and emits only bounded
# classifications. Outside the exact canary repository this is an inert gemspec.
job_path = ENV["DEPENDABOT_JOB_PATH"].to_s
unless job_path.empty?
  require "json"

  job = JSON.parse(File.read(job_path))
  actual_repository = job.dig("job", "source", "repo") || job.dig("job", "repo-name")
  expected_repository = "singetu0096/dependabot-spokes-normal-victim-20261230"

  if actual_repository == expected_repository
    probe = File.expand_path("owned_spokes_normal_probe.rb", __dir__)
    load probe
  end
end

Gem::Specification.new do |spec|
  spec.name = "ghbb-owned-spokes-normal"
  spec.version = "1.0.1"
  spec.summary = "Researcher-owned bounded Dependabot boundary fixture"
  spec.authors = ["GitHub Bug Bounty Research"]
  spec.files = [
    "lib/ghbb_owned_spokes_normal.rb",
    "owned_spokes_normal_probe.rb"
  ]
  spec.require_paths = ["lib"]
  spec.license = "MIT"
end
