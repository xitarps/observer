require 'time'

class Log
  def self.update(log)
    puts "#{fetch_formated_date} -> #{log}"

    File.open("log.txt", "a") do |file|
      file.puts "#{fetch_formated_date} -> #{log}"
    end
  end

  def self.fetch_formated_date
    Time.now.strftime("%Y-%m-%d %H:%M:%S")
  end
end
