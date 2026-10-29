# Membuat build configuration & scheme iOS per flavor (dev, staging, prod).
# Jalankan ulang aman (idempoten): ruby tool/ios_flavors.rb
# Butuh gem `xcodeproj` (sudah terpasang bersama CocoaPods).
require 'xcodeproj'
require 'fileutils'

ROOT = File.expand_path('..', __dir__)
PROJECT_PATH = File.join(ROOT, 'ios/Runner.xcodeproj')
BASE_ID = 'id.sch.smkn2semarang.bankprovita'

FLAVORS = {
  'dev' => { suffix: '.dev', name: 'Provita DEV' },
  'staging' => { suffix: '.stg', name: 'Provita STG' },
  'prod' => { suffix: '', name: 'Bank Provita' },
}.freeze
BASE_CONFIGS = %w[Debug Release Profile].freeze

project = Xcodeproj::Project.open(PROJECT_PATH)
flutter_group = project.main_group.find_subpath('Flutter', false)
runner = project.targets.find { |t| t.name == 'Runner' }

def find_or_create_xcconfig(group, config, flavor)
  file_name = "#{config}-#{flavor}.xcconfig"
  path = File.join(ROOT, 'ios/Flutter', file_name)
  pods = "Pods/Target Support Files/Pods-Runner/Pods-Runner.#{config.downcase}-#{flavor}.xcconfig"
  File.write(path, <<~XC)
    #include? "#{pods}"
    #include "Generated.xcconfig"
  XC
  ref_path = "Flutter/#{file_name}"
  ref = group.files.find { |f| [ref_path, file_name].include?(f.path) } || group.new_reference(ref_path)
  # Grup "Flutter" tidak punya path sendiri, jadi path referensi harus relatif ke ios/.
  ref.path = ref_path
  ref.name = file_name
  ref
end

FLAVORS.each do |flavor, info|
  BASE_CONFIGS.each do |config|
    name = "#{config}-#{flavor}"
    # Konfigurasi tingkat proyek.
    unless project.build_configurations.any? { |c| c.name == name }
      base = project.build_configurations.find { |c| c.name == config }
      new_config = project.add_build_configuration(name, config == 'Debug' ? :debug : :release)
      new_config.build_settings = base.build_settings.dup
    end
    project.build_configurations.find { |c| c.name == name }
           .build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'

    # Konfigurasi per target (Runner & RunnerTests).
    project.targets.each do |target|
      base = target.build_configurations.find { |c| c.name == config }
      cfg = target.build_configurations.find { |c| c.name == name }
      unless cfg
        cfg = target.add_build_configuration(name, config == 'Debug' ? :debug : :release)
        cfg.build_settings = base.build_settings.dup
        cfg.base_configuration_reference = base.base_configuration_reference
      end
      next unless target == runner

      cfg.base_configuration_reference = find_or_create_xcconfig(flutter_group, config, flavor)
      cfg.build_settings['PRODUCT_BUNDLE_IDENTIFIER'] = BASE_ID + info[:suffix]
      cfg.build_settings['APP_DISPLAY_NAME'] = info[:name]
    end
  end
end

# Konfigurasi bawaan (tanpa flavor) tetap memakai bundle id prod.
runner.build_configurations.each do |cfg|
  next unless BASE_CONFIGS.include?(cfg.name)

  cfg.build_settings['PRODUCT_BUNDLE_IDENTIFIER'] = BASE_ID
  cfg.build_settings['APP_DISPLAY_NAME'] = 'Bank Provita'
end
project.targets.each do |target|
  next if target == runner

  target.build_configurations.each do |cfg|
    cfg.build_settings['PRODUCT_BUNDLE_IDENTIFIER'] = "#{BASE_ID}.RunnerTests"
  end
end
project.save

# Scheme per flavor, diturunkan dari Runner.xcscheme.
schemes_dir = File.join(PROJECT_PATH, 'xcshareddata/xcschemes')
template = File.read(File.join(schemes_dir, 'Runner.xcscheme'))
FLAVORS.each_key do |flavor|
  scheme = template.gsub(/buildConfiguration = "(Debug|Release|Profile)"/) do
    "buildConfiguration = \"#{Regexp.last_match(1)}-#{flavor}\""
  end
  File.write(File.join(schemes_dir, "#{flavor}.xcscheme"), scheme)
end
puts 'Flavor iOS siap: ' + FLAVORS.keys.join(', ')
