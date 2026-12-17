# Memasang signing manual pada target Runner, konfigurasi Release-prod, di salinan
# kerja CI. Jangan commit hasilnya: signing lokal tetap diatur lewat Xcode.
# Diatur per target karena paket Swift ikut gagal bila profil diberikan lewat
# argumen xcodebuild.
#
# Pakai: ruby tool/ios_signing_ci.rb <team id> <nama provisioning profile>
require 'xcodeproj'

team, profil = ARGV
abort 'Pakai: ruby tool/ios_signing_ci.rb <team id> <nama provisioning profile>' if [team, profil].any? { |v| v.to_s.empty? }

project = Xcodeproj::Project.open(File.expand_path('../ios/Runner.xcodeproj', __dir__))
runner = project.targets.find { |t| t.name == 'Runner' }
config = runner.build_configurations.find { |c| c.name == 'Release-prod' }
config.build_settings.merge!(
  'CODE_SIGN_STYLE' => 'Manual',
  'CODE_SIGN_IDENTITY' => 'Apple Distribution',
  'CODE_SIGN_IDENTITY[sdk=iphoneos*]' => 'Apple Distribution',
  'DEVELOPMENT_TEAM' => team,
  'PROVISIONING_PROFILE_SPECIFIER' => profil,
)
project.save
puts "Signing Release-prod: tim #{team}, profil #{profil}"
