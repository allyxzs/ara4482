# Command-line demo for ARA 4482 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4482"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4482.summary(lang)
puts Ara4482.privacy_note(lang)
puts
puts "== Ideas =="
Ara4482::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4482.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4482.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4482.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4482::Task.new("venue", true), Ara4482::Task.new("cake")]
guests = [Ara4482::Guest.new("Ana", 1, true), Ara4482::Guest.new("Bob", 1)]
moments = [Ara4482::Moment.new("19:00", "arrival"), Ara4482::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4482.tasks_done(tasks)}/#{tasks.size} (#{Ara4482.progress(Ara4482.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4482.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4482.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4482.budget_share(195.5, guests.size)}"
puts Ara4482.retrospective(moments, lang)
puts Ara4482.welcome("Allyson", lang)
