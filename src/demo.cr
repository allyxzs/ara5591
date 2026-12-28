# Command-line demo for ARA 5591 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5591"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5591.summary(lang)
puts Ara5591.privacy_note(lang)
puts
puts "== Ideas =="
Ara5591::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5591.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5591.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5591.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5591::Task.new("venue", true), Ara5591::Task.new("cake")]
guests = [Ara5591::Guest.new("Ana", 1, true), Ara5591::Guest.new("Bob", 1)]
moments = [Ara5591::Moment.new("19:00", "arrival"), Ara5591::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5591.tasks_done(tasks)}/#{tasks.size} (#{Ara5591.progress(Ara5591.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5591.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5591.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5591.budget_share(195.5, guests.size)}"
puts Ara5591.retrospective(moments, lang)
puts Ara5591.welcome("Allyson", lang)
