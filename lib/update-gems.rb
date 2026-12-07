#
# Utility to update fluent-package-builder/fluent-package/Gemfile
#

require 'optparse'
require 'open-uri'
require 'json'
require 'fileutils'
begin
  require 'pastel'
rescue LoadError
  puts "Prerequisite:\n\tgem install pastel"
  exit 1
end

options = {
  lts: false,
  replace: true,
  gemfile: "Gemfile"
}

class GemfileUpdateChecker
  def initialize(options)
    @options = options
    @gemfile_path = options[:gemfile]
    @new_gemfile_path = @gemfile_path + ".new"
    @pastel = Pastel.new
    @freeze_in_lts = %w(oj)
  end

  def fetch_latest_version(gem, version)
    return fetch_latest_teeny_version(gem, version) if @options[:lts]

    latest_version = version
    URI.open("https://rubygems.org/api/v1/gems/#{gem}.json") do |request|
      latest_version = JSON.parse(request.read)["version"]
    end
    [latest_version, ""]
  end

  # LTS takes only teeny updates, the same range as `~> version`.
  # Some gems keep releasing teeny updates for an older series after a newer
  # minor or major version, e.g. elasticsearch 8.19.3 after 9.x. So look for
  # the latest teeny update in all released versions, not only in the latest one.
  # The versions API returns one entry per platform build. Take the teeny update
  # only from versions that have a `ruby` build, because some older series have
  # releases only for other platforms, e.g. jrjackson 0.3.9 only for java.
  def fetch_latest_teeny_version(gem, version)
    current_version = Gem::Version.new(version)
    upper_bound = current_version.bump
    released_versions = []
    ruby_platform_versions = []
    URI.open("https://rubygems.org/api/v1/versions/#{gem}.json") do |request|
      JSON.parse(request.read).each do |entry|
        entry_version = Gem::Version.new(entry["number"])
        next if entry_version.prerelease?
        released_versions << entry_version
        ruby_platform_versions << entry_version if entry["platform"] == Gem::Platform::RUBY
      end
    end

    latest_version = version
    messages = []
    latest_teeny_version = ruby_platform_versions.select { |v| v > current_version && v < upper_bound }.max
    if latest_teeny_version
      if @freeze_in_lts.include?(gem)
        messages << @pastel.red.on_black("WARN: skip even though teeny update #{gem} #{latest_teeny_version} for LTS")
      else
        latest_version = latest_teeny_version.to_s
      end
    end
    latest_released_version = released_versions.max
    if latest_released_version && latest_released_version >= upper_bound
      messages << @pastel.yellow.on_black("WARN: skip #{gem} #{latest_released_version} for LTS")
    end
    [latest_version, messages.join(" ")]
  end

  def show_latest_version(gem, version, latest_version, appendix = "")
    if version != latest_version
      puts "GEM: #{gem} #{version} => #{@pastel.magenta.on_black( latest_version )} #{appendix}"
    else
      puts "GEM: #{gem} #{latest_version} #{appendix}"
    end
  end

  def generate_updated_gemfile
    contents = ""
    File.open(@gemfile_path, "r") do |gemfile|
      gemfile.readlines.each do |line|
        if line.start_with?("gem")
          if line =~ /^gem "(.+)", "(.+)"(.*)/
            plugin=$1
            version=$2
            rest=$3
            latest_version, warning = fetch_latest_version(plugin, version)
            show_latest_version(plugin, version, latest_version, warning)
            contents << "gem \"#{plugin}\", \"#{latest_version}\"#{rest}\n"
          elsif line =~ /^gem "(.+)", '(.+)'/
            plugin=$1
            version=$2
            latest_version, warning = fetch_latest_version(plugin, version)
            show_latest_version(plugin, version, latest_version, warning)
            contents << "gem \"#{plugin}\", \"#{latest_version}\"\n"
          else
            contents << line
          end
        else
          contents << line
        end
      end
    end
    contents
  end

  def run
    File.open(@new_gemfile_path, "w+") do |gemfile|
      contents = generate_updated_gemfile
      gemfile.puts(contents)
      puts "#{@new_gemfile_path} was generated successfully"
    end
    if @options[:replace]
      FileUtils.cp(@new_gemfile_path, @gemfile_path)
      puts "#{@gemfile_path} was replaced with #{@new_gemfile_path} successfully"
    else
      puts "#{@gemfile_path} was not replaced with #{@new_gemfile_path}"
    end
  end
end
