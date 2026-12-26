# Command-line demo for ARA 4394 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4394"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4394.summary(lang)
puts Ara4394.privacy_note(lang)
puts
puts "== Ideas =="
Ara4394::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4394.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4394.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4394.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4394::Task.new("venue", true), Ara4394::Task.new("cake")]
guests = [Ara4394::Guest.new("Ana", 1, true), Ara4394::Guest.new("Bob", 1)]
moments = [Ara4394::Moment.new("19:00", "arrival"), Ara4394::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4394.tasks_done(tasks)}/#{tasks.size} (#{Ara4394.progress(Ara4394.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4394.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4394.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4394.budget_share(195.5, guests.size)}"
puts Ara4394.retrospective(moments, lang)
puts Ara4394.welcome("Allyson", lang)
