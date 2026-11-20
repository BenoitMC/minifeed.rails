SimpleCov.merge_timeout 3600

if $PROGRAM_NAME.include?("rspec")
  if ARGV.join(" ").match?(/exclude.+system/)
    SimpleCov.command_name "rspec_unit"
  elsif ARGV.join(" ").include?("system")
    SimpleCov.command_name "rspec_system"
  end
end

Dir.glob(File.join("app", "**")).each do |path|
  path = Pathname.new(path)
  SimpleCov.group path.basename.to_s.capitalize, path.to_path
end
