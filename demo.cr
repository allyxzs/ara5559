# Command-line demo for ARA 5559 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5559"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5559.summary(lang)
puts Ara5559.privacy_note(lang)
puts
puts "== Ideas =="
Ara5559::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5559.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5559.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5559.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5559::Task.new("venue", true), Ara5559::Task.new("cake")]
guests = [Ara5559::Guest.new("Ana", 1, true), Ara5559::Guest.new("Bob", 1)]
moments = [Ara5559::Moment.new("19:00", "arrival"), Ara5559::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5559.tasks_done(tasks)}/#{tasks.size} (#{Ara5559.progress(Ara5559.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5559.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5559.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5559.budget_share(195.5, guests.size)}"
puts Ara5559.retrospective(moments, lang)
puts Ara5559.welcome("Allyson", lang)
