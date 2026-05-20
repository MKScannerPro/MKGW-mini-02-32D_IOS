#
# Be sure to run `pod lib lint MKGatewayMiniTwo.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MKGatewayMiniTwo'
  s.version          = '0.0.1'
  s.summary          = 'A short description of MKGatewayMiniTwo.'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/lovexiaoxia/MKGatewayMiniTwo'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKGatewayMiniTwo.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '14.0'
  
  s.resource_bundles = {
    'MKGatewayMiniTwo' => ['MKGatewayMiniTwo/Assets/*.png']
  }
  
  s.dependency 'MLInputDodger'
  
  s.dependency 'MKBaseModuleLibrary'
  s.dependency 'MKCustomUIModule'
  s.dependency 'MKScannerCommonModule'
  
  s.subspec 'Target' do |target|
    
    target.source_files = 'MKGatewayMiniTwo/Classes/Target/**/*.{h,m}'
    target.preserve_paths = 'MKGatewayMiniTwo/Classes/Target/**/*'
    
    target.dependency 'MKGatewayMiniTwo/Functions'
  
  end
  
  s.subspec 'CTMediator' do |mediator|
    
    mediator.source_files = 'MKGatewayMiniTwo/Classes/CTMediator/**/*.{h,m}'
    mediator.preserve_paths = 'MKGatewayMiniTwo/Classes/CTMediator/**/*'
    
    mediator.dependency 'CTMediator'
  
  end
  
  s.subspec 'DatabaseManager' do |database|
    database.source_files = 'MKGatewayMiniTwo/Classes/DatabaseManager/**/*.{h,m}'
    database.preserve_paths = 'MKGatewayMiniTwo/Classes/DatabaseManager/**/*'
    
    database.dependency 'MKGatewayMiniTwo/SDK'
    
    database.dependency 'FMDB'
    
    database.dependency 'MKGatewayMiniTwo/DeviceModel'
  end
  
  s.subspec 'DeviceModel' do |device|
    
    device.source_files = 'MKGatewayMiniTwo/Classes/DeviceModel/**/*.{h,m}'
    device.preserve_paths = 'MKGatewayMiniTwo/Classes/DeviceModel/**/*'

    device.dependency 'MKBaseModuleLibrary'
    device.dependency 'MKGatewayMiniTwo/SDK'
  
  end
  
  s.subspec 'SDK' do |sdk|
    sdk.source_files = 'MKGatewayMiniTwo/Classes/SDK/**/*.{h,m}'
    sdk.preserve_paths = 'MKGatewayMiniTwo/Classes/SDK/**/*'
    
    sdk.dependency 'MKBaseBleModule'
    sdk.dependency 'MKBaseMQTTModule'
    
  end
  
  s.subspec 'LoginManager' do |login|
    login.source_files = 'MKGatewayMiniTwo/Classes/LoginManager/**/*.{h,m}'
    login.preserve_paths = 'MKGatewayMiniTwo/Classes/LoginManager/**/*'
  
    login.dependency 'MKIotCloudManager'
  end
  
  s.subspec 'ScannerModuleManager' do |scannerModule|
    scannerModule.source_files = 'MKGatewayMiniTwo/Classes/ScannerModuleManager/**/*.{h,m}'
    scannerModule.preserve_paths = 'MKGatewayMiniTwo/Classes/ScannerModuleManager/**/*'
  
    scannerModule.dependency 'MKScannerCommonModule'
  
    scannerModule.dependency 'MKGatewayMiniTwo/SDK'
  end
  
  s.subspec 'Functions' do |functions|
    
    functions.source_files = 'MKGatewayMiniTwo/Classes/Functions/**/*.{h,m}'
    functions.preserve_paths = 'MKGatewayMiniTwo/Classes/Functions/**/*'
    
    functions.dependency 'MKGatewayMiniTwo/SDK'
    functions.dependency 'MKGatewayMiniTwo/DatabaseManager'
    functions.dependency 'MKGatewayMiniTwo/CTMediator'
    functions.dependency 'MKGatewayMiniTwo/DeviceModel'
    functions.dependency 'MKGatewayMiniTwo/CTMediator'
    functions.dependency 'MKGatewayMiniTwo/LoginManager'
    functions.dependency 'MKGatewayMiniTwo/ScannerModuleManager'
    
  end
  
end
