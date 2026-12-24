require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name          = "mccsoft-react-native-matomo"
  s.version       = package["version"]
  s.summary       = package["description"]
  s.homepage      = package["homepage"]
  s.license       = package["license"]
  s.authors       = package["author"]

  s.swift_version = '5.0'
  s.platforms     = { :ios => "15.0", :tvos => "15.0" }
  s.source        = { :git => "https://github.com/mccsoft/react-native-matomo.git", :tag => "#{s.version}" }

  s.source_files  = "ios/**/*.{h,m,mm,swift}"

  s.dependency "React-Core"

  matomo_version = "7.9.0"
  if defined?($RNMatomoUseSwiftPM) && $RNMatomoUseSwiftPM
    unless defined?(spm_dependency)
      raise "RNMatomoUseSwiftPM requires React Native's spm_dependency helper."
    end

    spm_dependency(s,
      url: "https://github.com/matomo-org/matomo-sdk-ios.git",
      requirement: { kind: "exactVersion", version: matomo_version },
      products: ["MatomoTracker"]
    )
  else
    s.dependency "MatomoTracker", matomo_version
  end
end
