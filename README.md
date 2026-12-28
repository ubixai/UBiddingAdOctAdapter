# UBiddingAdOctAdapter

UBidding 章鱼 Octopus Adapter。

CocoaPods 版本是 `2.6.11.26.1`。Swift Package Manager 使用 tag `2.6.11-26-1`。`2.6.11.26.1` 与 `2.6.11-26-1` 指向同一个包含 `Package.swift` 的提交。

### 使用 Swift Package Manager

```swift
.package(
    url: "https://github.com/ubixai/UBiddingAdOctAdapter.git",
    exact: "2.6.11-26-1"
)
```

这个包会带上 `UBiddingAdSDK` `4.2.0 及以上` 和 `OctopusSDK` `2.6.11.26`。OctopusSDK 的 4 段版本号不符合 SwiftPM SemVer，`Package.swift` 用 revision 锁定到该 tag 对应的提交 `b710b542`。`UBiddingAdSDK` 再带上 `UBiXDaq` `2.8.1`。

```objc
@import UBiddingAdOctAdapter;
@import UBiddingAdSDK;
@import OctopusSDK;
```

宿主 target 的 Other Linker Flags 增加 `$(inherited) -ObjC`。
