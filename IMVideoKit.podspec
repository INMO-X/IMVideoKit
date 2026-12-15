#
# Binary pod. Copied to the public repo as IMVideoKit.podspec.
# CocoaPods dependencies stay on the host. NvStreamingSdkCore is the vendor
# dylib and is vendored beside the static archive, not merged into it.
#
Pod::Spec.new do |s|
  s.name             = 'IMVideoKit'
  s.version          = '0.1.5'
  s.summary          = 'INMO template video SDK (static XCFramework)'
  s.description      = <<-DESC
  无 UI 的模板成片 SDK 静态二进制。美摄 NvStreamingSdkCore 以独立动态 xcframework
  随包分发，不合并进本静态库。Moya / ObjectMapper / SSZipArchive / IMBaseKit /
  IMMediaKit 由宿主链接同一份。
                       DESC

  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'jiangqi' => 'jiangqi@inmo.com' }
  s.homepage         = 'https://github.com/INMO-X/IMVideoKit'
  s.source           = { :git => 'https://github.com/INMO-X/IMVideoKit.git', :tag => s.version.to_s }

  s.ios.deployment_target = '15.0'
  s.swift_version    = '5.0'
  s.static_framework = true

  s.vendored_frameworks = [
    'XCFrameworks/IMVideoKit.xcframework',
    'Frameworks/NvStreamingSdkCore.xcframework'
  ]

  s.frameworks = 'Foundation', 'UIKit', 'AVFoundation'
  s.resource_bundles = {
    'IMVideoKitResources' => ['IMVideoKit/Resources/*.lic'],
    'IMVideoKit' => ['IMVideoKit/Resources/PrivacyInfo.xcprivacy']
  }

  s.dependency 'IMBaseKit', '0.1.5'
  s.dependency 'IMMediaKit/Core', '0.1.5'
  s.dependency 'Moya', '15.0.0'
  s.dependency 'ObjectMapper', '4.4.2'
  s.dependency 'SSZipArchive', '2.4.3'
end
