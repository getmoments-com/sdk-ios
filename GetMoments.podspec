Pod::Spec.new do |spec|
  spec.name                = "GetMoments"
  spec.version             = "0.2.12"
  spec.license             = { :type => 'Custom', :file => 'LICENCE.md' }
  spec.homepage            = "https://getmoments.com"
  spec.author              = { "dv" => "david.vadura@evolwings.net" }
  spec.summary             = "SDK containing functionality of Get Moments, enabling developers to easily embed Get Moments into their app."
  spec.source              = { :git => "https://git.ximilar.com/getmoments/mobile/ios-sdk.git", :tag => "#{spec.version}" }
  spec.platform            = :ios, '15.6'
  spec.readme              = 'README.md'
  spec.vendored_frameworks = ['GetMoments.xcframework', 'Nuke.xcframework']
  spec.libraries           = 'sqlite3'
  spec.resources           = ['GetMoments.bundle']
  spec.dependency 'FirebaseAuth', '~> 11.9.0'
  spec.dependency 'FirebaseMessaging', '~> 11.9.0'
  spec.dependency 'GoogleSignIn', '~> 7.1.0'
  spec.dependency 'AWSCore', '~> 2.34.2'
  spec.dependency 'AWSS3', '~> 2.34.2'
  spec.dependency 'Kingfisher', '~> 7.12'
  spec.dependency 'SmoothGradient', '~> 1.0.0'
end
