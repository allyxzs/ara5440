# Command-line demo for ARA 5440 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5440"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5440.summary(lang)
puts Ara5440.privacy_note(lang)
puts
puts "== Ideas =="
Ara5440::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5440.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5440.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5440.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5440::Task.new("venue", true), Ara5440::Task.new("cake")]
guests = [Ara5440::Guest.new("Ana", 1, true), Ara5440::Guest.new("Bob", 1)]
moments = [Ara5440::Moment.new("19:00", "arrival"), Ara5440::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5440.tasks_done(tasks)}/#{tasks.size} (#{Ara5440.progress(Ara5440.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5440.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5440.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5440.budget_share(195.5, guests.size)}"
puts Ara5440.retrospective(moments, lang)
puts Ara5440.welcome("Allyson", lang)
