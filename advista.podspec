Pod::Spec.new do |s|
  s.name             = 'advista'
  s.version          = '1.0.0'
  s.summary          = 'Advista iOS SDK - 广告SDK'
  s.description      = <<-DESC
  Advista iOS SDK 是一个功能完整的广告SDK，支持开屏广告、插屏广告、信息流广告等多种广告形式。
                       DESC

  s.homepage         = 'https://github.com/Tuiyi-Advista/Advista-ios'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Eric' => '819473904@qq.com' }
  
  # 从 GitHub Releases 下载 framework（只发布产物，不包含源代码）
  # 注意：确保 GitHub Release 中已上传对应版本的 advista.framework.zip
  s.source           = { 
    :http => "https://github.com/Tuiyi-Advista/Advista-ios/releases/download/#{s.version}/advista.framework.zip",
    :type => 'zip'
  }

  s.ios.deployment_target = '12.0'
  s.requires_arc = true

  # 使用 framework（从 zip 解压后的路径）
  # zip 解压后，framework 应该在根目录
  s.vendored_frameworks = 'advista.framework'

  # 公开头文件（framework 中已包含，但可以显式声明）
  s.public_header_files = 'advista.framework/Headers/*.h'

  # 依赖
  s.dependency 'OpenSSL-Universal', '~> 1.1'

  # Framework 依赖
  s.frameworks = 'UIKit', 'Foundation', 'CoreMotion', 'AVFoundation', 'WebKit', 'SafariServices', 'CoreTelephony', 'SystemConfiguration', 'CoreLocation', 'AdSupport', 'AppTrackingTransparency'

  # 编译设置
  s.pod_target_xcconfig = {
    'ONLY_ACTIVE_ARCH' => 'NO'
  }
end
