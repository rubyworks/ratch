require 'tmpdir'
require 'ae'
require 'fileutils'
require 'pathname'

# Each demonstration starts in an empty directory. QED runs them in a
# temporary directory of its own (tmp/qed), which is checked before
# anything is removed.
Before :demo do
  here = Dir.pwd
  unless here.split('/').include?('qed') || here.start_with?(Dir.tmpdir)
    abort "Not in QED's temporary directory: #{here}"
  end
  Dir.children(here).each{ |entry| FileUtils.rm_rf(File.join(here, entry)) }
end

When "consisting of the following entries" do |text|
  text.split(/\s+/).each do |file|
    if /\/$/ =~ file
      FileUtils.mkdir_p(file) unless File.directory?(file)
    else
      File.open(file, 'w+'){ |f| f << "SAMPLE #{file}".upcase }
    end
  end
end

When "Let's say we have a Ratch script called '(((.*?)))'" do |file, text|
  File.open(file, 'w'){ |f| f << text }
end
