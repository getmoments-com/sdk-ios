Pod::Spec.new do |spec|
  spec.name                = "GetMoments"
  spec.version             = "3.7.6"
  spec.license             = { :type => 'Custom', :file => 'LICENCE.md' }
  spec.homepage            = "https://getmoments.com"
  spec.author              = { "dv" => "david.vadura@evolwings.net" }
  spec.summary             = "SDK containing functionality of Get Moments, enabling developers to easily embed Get Moments into their app."
  spec.source              = { :http => "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.7.6/downloads/GetMoments-3.7.6.zip", :sha256 => "45fcf95791ba4d5d45054504fe41be0affd045784fdf84b55654f1d89b8e82df" }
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
