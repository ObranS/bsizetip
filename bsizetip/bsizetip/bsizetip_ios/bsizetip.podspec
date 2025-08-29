Pod::Spec.new do |s|
  s.name             = 'bsizetip'
  s.version          = '1.0.0'
  s.summary          = 'BSizeTip iOS library'
  s.description      = 'BSizeTip iOS native library for BMI calculations and size recommendations'
  s.homepage         = 'https://github.com/your-repo/bsizetip'
  s.license          = { :type => 'MIT', :file => '../../../LICENSE' }
  s.author           = { 'Your Name' => 'your-email@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'bsizetip/**/*.swift'
  s.platform         = :ios, '12.0'
  s.swift_version    = '5.0'
end