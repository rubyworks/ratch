require 'ae'
require 'fileutils'
require 'pathname'

# Each demonstration starts in an empty directory: QED's temporary
# one (tmp/qed), where the demonstrations are run.
Before :demo do
  clear_working_directory!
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
