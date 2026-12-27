# Command-line demo for ARA 5202 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5202"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5202.summary(lang)
puts Ara5202.privacy_note(lang)
puts
puts "== Ideas =="
Ara5202::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5202.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5202.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5202.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5202::Task.new("venue", true), Ara5202::Task.new("cake")]
guests = [Ara5202::Guest.new("Ana", 1, true), Ara5202::Guest.new("Bob", 1)]
moments = [Ara5202::Moment.new("19:00", "arrival"), Ara5202::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5202.tasks_done(tasks)}/#{tasks.size} (#{Ara5202.progress(Ara5202.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5202.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5202.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5202.budget_share(195.5, guests.size)}"
puts Ara5202.retrospective(moments, lang)
puts Ara5202.welcome("Allyson", lang)
