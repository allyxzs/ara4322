# Command-line demo for ARA 4322 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4322"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4322.summary(lang)
puts Ara4322.privacy_note(lang)
puts
puts "== Ideas =="
Ara4322::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4322.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4322.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4322.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4322::Task.new("venue", true), Ara4322::Task.new("cake")]
guests = [Ara4322::Guest.new("Ana", 1, true), Ara4322::Guest.new("Bob", 1)]
moments = [Ara4322::Moment.new("19:00", "arrival"), Ara4322::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4322.tasks_done(tasks)}/#{tasks.size} (#{Ara4322.progress(Ara4322.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4322.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4322.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4322.budget_share(195.5, guests.size)}"
puts Ara4322.retrospective(moments, lang)
puts Ara4322.welcome("Allyson", lang)
