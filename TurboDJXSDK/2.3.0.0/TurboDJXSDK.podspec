Pod::Spec.new do |s|
  s.name         = 'TurboDJXSDK'    # 库名称
  s.version      = '2.3.0.0'    # 版本号，与push到GitHub的tag号一致
  s.summary      = 'TurboSDK'   # 库的描述信息
  s.homepage     = 'https://markmedia.com.cn/#/'  
  s.license      = 'MIT'   # 固定
  s.authors      = {'lee' => '417151840@qq.com'}  # 作者 => 邮箱
  s.platform     = :ios, '12.0'    # iOS版本最低限制
  s.source       = {:git => 'https://github.com/kookf/TurboDJXSDK.git', :tag => '2.3.0'}     # 前部分是库在GitHub上的地址  后边意思是tag与库version一致
  # s.source_files = 'TurboDJXSDK.framework/Headers/**/*.{h,m}'  # 路径
  
  s.vendored_frameworks= ['TurboDJXSDK.framework']
  
  s.resources = 'TurboDJXSDK.framework/TurboDJXSDK.bundle'

  s.dependency 'SDWebImage'

  s.frameworks   = 'UIKit', 'Foundation' # 依赖框架
  s.requires_arc = true   # arc
# 下面这段是推荐的 xcconfig 防止 simulator 构建失败
s.pod_target_xcconfig = {
  'VALID_ARCHS' => 'x86_64 armv7 arm64',
  'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64'
}

end
