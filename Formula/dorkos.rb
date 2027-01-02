class Dorkos < Formula
  desc "OS-layer for AI agents — scheduling, memory, and coordination"
  homepage "https://dorkos.dev"
  url "https://registry.npmjs.org/dorkos/-/dorkos-0.169.2.tgz"
  sha256 "f53315fab22053fc5c6a41b58235b77a2854734314182bd198330b3e06d3fadc"
  license "MIT"

  depends_on "node@22"

  def install
    # Native dependencies need their install scripts, which std_npm_args turns off.
    # rubocop:disable FormulaAudit/StdNpmArgs
    system "npm", "install", "--global", "--prefix", prefix, "dorkos@#{version}"
    # rubocop:enable FormulaAudit/StdNpmArgs
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dorkos --version")
  end
end
