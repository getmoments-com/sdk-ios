Pod::Spec.new do |spec|
  spec.name                = "GetMoments"
  spec.version             = "4.0.10"
  spec.license             = { :type => 'Custom', :file => 'LICENCE.md' }
  spec.homepage            = "https://getmoments.com"
  spec.author              = { "dv" => "david.vadura@evolwings.net" }
  spec.summary             = "SDK containing functionality of Get Moments, enabling developers to easily embed Get Moments into their app."
  spec.source              = { :http => "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.0.10/downloads/GetMoments-4.0.10.zip", :sha256 => "897689b604a076a707b60e4568029c950bea1b19af85559e6584c84fa7cccad0" }
  spec.platform            = :ios, '15.6'
  spec.readme              = 'README.md'
  spec.vendored_frameworks = ['GetMoments.xcframework', 'Nuke.xcframework', 'Lottie.xcframework']
  spec.libraries           = 'sqlite3'
  spec.resources           = ['GetMoments.bundle']
  spec.dependency 'GoogleSignIn', '~> 7.1.0'
  spec.dependency 'AWSCore', '~> 2.34.2'
  spec.dependency 'AWSS3', '~> 2.34.2'
  spec.dependency 'SmoothGradient', '~> 1.0.0'
end
