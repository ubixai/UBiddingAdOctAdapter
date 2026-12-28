
Pod::Spec.new do |s|
  s.name             = 'UBiddingAdOctAdapter'
  s.version          = '2.6.11.26.1'
  s.summary          = 'UBiX聚合Sass SDK Octopus Adapter'
  s.homepage         = 'https://www.ubixai.com/product/md'
  s.author           = { 'zhugq' => 'guoqiang.zhu@ubixai.com' }
  s.source           = { :git => 'https://github.com/ubixai/UBiddingAdOctAdapter.git', :tag => s.version.to_s }
  s.ios.deployment_target = '13.0'

  s.static_framework = true
  s.vendored_frameworks = 'UBiddingAdOctAdapter.xcframework'

  s.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '$(inherited) -ObjC' }

  s.dependency 'UBiddingAdSDK'
  s.dependency 'OctopusSDK', '2.6.11.26'
end
