class Autodewarp < Formula
  desc "Automatic page dewarping software"
  homepage "https://github.com/dbenjaminmiller/dewarper"
  url "https://github.com/dbenjaminmiller/dewarper/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b212ec1f02c6311f90a1cb96797a97611fdff534bb253e1bdc05cbd413e83c4a"
  license "MIT-0"

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on "nlohmann-json" => :build
  depends_on "pkgconf" => :build
  depends_on "glog"
  depends_on "imagemagick"
  depends_on "libtiff"
  depends_on :macos
  depends_on "opencv"
  depends_on "tbb"
  depends_on "tesseract"
  depends_on "zstd"

  uses_from_macos "python" => :build

  def install
    ENV.runtime_cpu_detection
    libraries = buildpath/"dawn-onnxruntime"
    system "python3", "packaging/build-dawn-onnxruntime.py",
           "--target", "macos-#{Hardware::CPU.arch}", "--jobs", ENV.make_jobs,
           "--work", buildpath/"work", "--prefix", libraries
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja",
           "-DCMAKE_PREFIX_PATH=#{libraries}",
           "-DDEWARPER_BUILD_GUI=OFF",
           "-DHOMEBREW_ALLOW_FETCHCONTENT=ON",
           *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/autodewarp --version")
    assert_match version.to_s, shell_output("#{bin}/autodewarp-batch --version")
  end
end
