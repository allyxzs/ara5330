# Command-line demo for ARA 5330 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5330"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5330.summary(lang)
puts Ara5330.privacy_note(lang)
puts
puts "== Ideas =="
Ara5330::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5330.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5330.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5330.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5330::Task.new("venue", true), Ara5330::Task.new("cake")]
guests = [Ara5330::Guest.new("Ana", 1, true), Ara5330::Guest.new("Bob", 1)]
moments = [Ara5330::Moment.new("19:00", "arrival"), Ara5330::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5330.tasks_done(tasks)}/#{tasks.size} (#{Ara5330.progress(Ara5330.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5330.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5330.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5330.budget_share(195.5, guests.size)}"
puts Ara5330.retrospective(moments, lang)
puts Ara5330.welcome("Allyson", lang)
