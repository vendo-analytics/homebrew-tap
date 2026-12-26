cask "gam" do
  version "0.3.27,35"
  sha256 "8efb62dce66c4ac30bd503dcf1138eb4c7e65bd0efcdf2b2a6f3588e1961297a"

  url "https://www.gam.so/downloads/gam-#{version.csv.first}-#{version.csv.second}-local.dmg"
  name "gam"
  desc "Local-first marketing data warehouse for Mac built on DuckDB"
  homepage "https://www.gam.so/"

  depends_on arch: :arm64

  app "gam.app"

  caveats <<~EOS
    gam requires Apple silicon (M1 or later) and macOS 26 or later.
    Need a shared cloud marketing data platform? See Vendo at https://vendodata.com.
  EOS
end
