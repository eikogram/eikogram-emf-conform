# frozen_string_literal: true

require "spec_helper"

# The lens reads its rule manifest at run time (WMF rejection citations), so an installed gem must carry it.
RSpec.describe "Eikogram::EmfConform packaging" do
  it "ships every rule manifest file in the gem" do
    root = File.expand_path("../../..", __dir__)
    files = Dir.chdir(root) { Gem::Specification.load("eikogram-emf-conform.gemspec").files }
    manifests = Dir.chdir(root) { Dir.glob("lib/eikogram/emf_conform/manifest/*.yml") }
    expect(manifests).not_to be_empty
    expect(manifests - files).to be_empty
  end
end
