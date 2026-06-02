Pod::Spec.new do |spec|
  spec.name                = "GetMoments"
  spec.version             = "3.7.2"
  spec.license             = { :type => 'Custom', :file => 'LICENCE.md' }
  spec.homepage            = "https://getmoments.com"
  spec.author              = { "dv" => "david.vadura@evolwings.net" }
  spec.summary             = "SDK containing functionality of Get Moments, enabling developers to easily embed Get Moments into their app."
  spec.source              = { :http => "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.7.2/downloads/GetMoments-3.7.2.zip", :sha256 => "ebfb071da26829c6aa3dc22583f8337a0ae4f2e184e481c996dc2492b52dcb72" }
  spec.platform            = :ios, '15.6'
  spec.readme              = 'README.md'
  spec.vendored_frameworks = ['GetMoments.xcframework', 'Nuke.xcframework', 'Lottie-Static.xcframework']
  spec.libraries           = 'sqlite3'
  spec.resources           = ['GetMoments.bundle']
  spec.dependency 'GoogleSignIn', '~> 7.1.0'
  spec.dependency 'AWSCore', '~> 2.34.2'
  spec.dependency 'AWSS3', '~> 2.34.2'
  spec.dependency 'SmoothGradient', '~> 1.0.0'
end
