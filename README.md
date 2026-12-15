# IMVideoKit

无 UI 的模板成片 SDK，**静态 XCFramework**。美摄 `NvStreamingSdkCore` 是动态库，单独随包分发，不合并进静态归档。Moya、ObjectMapper、SSZipArchive、IMBaseKit、IMMediaKit 由宿主链接同一份。

## 环境

- iOS 15.0+
- Swift 5
- Xcode 15+
- CocoaPods，`use_frameworks!` 静态或动态均可

## 安装

```ruby
platform :ios, '15.0'
use_frameworks! :linkage => :static

target 'YourApp' do
  pod 'IMBaseKit', :git => 'https://github.com/INMO-X/IMBaseKit.git', :tag => '0.1.5'
  pod 'IMMediaKit', :git => 'https://github.com/INMO-X/IMMediaKit.git', :tag => '0.1.5'
  pod 'IMVideoKit', :git => 'https://github.com/INMO-X/IMVideoKit.git', :tag => '0.1.5'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'].to_f < 15.0
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      end
    end
  end
end
```

依赖版本与打这个包时一致：IMBaseKit 0.1.3、IMMediaKit/Core 0.1.3、Moya 15.0.0、ObjectMapper 4.4.2、SSZipArchive 2.4.3。

`IMVideoKitResources.bundle` 是美摄授权 `.lic`，绑定宿主 Bundle ID。`IMVideoKit.bundle` 是隐私清单。两个名字都不能改。业务代码不要 `import NvStreamingSdkCore`。

## 用法

```swift
import IMMediaKit
import IMVideoKit

try? IMMediaSDK.shared.start(configuration: .default)
precondition(IMVideoKit.shared.isLicenseFilePresent)
_ = IMVideoKit.shared.start()
```

`isLicenseFilePresent` 只检查资源包里有没有 `.lic`，不消耗一次性授权校验。Release 二进制里授权失败不会放行合成。

细节见 [docs/USAGE.md](docs/USAGE.md)，隐私见 [docs/PRIVACY.md](docs/PRIVACY.md)。[Example/](Example/) 用 tag `0.1.5`。
