#!/usr/bin/env ruby
# Convert leading 4-space HAML indentation to 2-space, safely.
# Writes a .bak next to each changed file.

changed = []

Dir.glob('app/views/**/*.haml').each do |path|
  original = File.read(path)
  lines = original.lines

  transformed = lines.map do |line|
    if line =~ /\A( +)/
      lead = Regexp.last_match(1).size
      # Only transform lines that use multiples of 4 for indentation
      if lead > 0 && (lead % 4).zero?
        (' ' * (lead / 2)) + line[lead..-1]
      else
        line
      end
    else
      line
    end
  end

  # Remove trailing blank lines and ensure single newline at EOF
  transformed.pop while transformed.any? && transformed.last.strip.empty?
  transformed << "\n" if transformed.any? && !transformed.last.end_with?("\n")

  new_content = transformed.join
  next if new_content == original

  File.write("#{path}.bak", original) unless File.exist?("#{path}.bak")
  File.write(path, new_content)
  changed << path
end

puts "Updated #{changed.size} HAML files to 2-space indentation."
puts "Backups saved as *.bak"
