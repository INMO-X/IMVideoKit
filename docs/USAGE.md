# IMVideoKit 接入

iOS 15+，Swift 5，Xcode 15+。宿主 `use_frameworks!` 静态或动态都可以。部署目标低于 15 的 pod 要在 `post_install` 里抬到 15.0。

```ruby
platform :ios, '15.0'
use_frameworks! :linkage => :static

target 'YourApp' do
  pod 'IMBaseKit', :git => 'https://github.com/INMO-X/IMBaseKit.git', :tag => '0.1.2'
  pod 'IMMediaKit', :git => 'https://github.com/INMO-X/IMMediaKit.git', :tag => '0.1.2'
  pod 'IMVideoKit', :git => 'https://github.com/INMO-X/IMVideoKit.git', :tag => '0.1.2'
end
```

`IMVideoKitResources.bundle` 里是美摄授权 `.lic`，绑定宿主 Bundle ID。`IMVideoKit.bundle` 是隐私清单。两个名字都不能改。

```swift
import IMMediaKit
import IMVideoKit

try? IMMediaSDK.shared.start(configuration: .default)
if !IMVideoKit.shared.isLicenseFilePresent {
    // 资源包没打进 App
}
if !IMVideoKit.shared.start() {
    // .lic 过期或包名不匹配。Release 下会拒绝合成。
}
```

模板列表依赖 IMBaseKit 的环境和登录 token。成片默认进 IMMediaKit 沙盒。调用细节见源码仓 `docs/README.md` 的能力表。`NvStreamingSdkCore` 不要在业务侧 import。

编译这个二进制时的 `#if DEBUG` 已经裁掉。授权失败在 Release 里不会放行。
