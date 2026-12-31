class Xynoros < Formula
  desc "Command-line tool for running and managing local Xynolog stacks"
  homepage "https://github.com/xynoros/cli"
  url "https://github.com/xynoros/cli.git",
      tag:      "v26.12.3",
      revision: "9715a670f5d5d0ce3b64186ac8ee31553def8afb"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "git"

  def install
    ldflags = "-s -w " \
              "-X github.com/xynoros/cli/internal/launcher.BuildVersion=#{version} " \
              "-X github.com/xynoros/cli/internal/launcher.BuildCommit=#{stable.specs[:revision]} " \
              "-X github.com/xynoros/cli/internal/launcher.BuildDate=homebrew"
    system "go", "build", *std_go_args(ldflags:), "./cmd/xynoros"
  end

  test do
    assert_equal "xynoros #{version} (commit #{stable.specs[:revision]}, built homebrew)",
                 shell_output("#{bin}/xynoros --version").strip
  end
end
