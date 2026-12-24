# Command-line demo for ARA 4052 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4052"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4052.summary(lang)
puts Ara4052.privacy_note(lang)
puts
puts "== Ideas =="
Ara4052::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4052.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4052.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4052.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4052::Task.new("venue", true), Ara4052::Task.new("cake")]
guests = [Ara4052::Guest.new("Ana", 1, true), Ara4052::Guest.new("Bob", 1)]
moments = [Ara4052::Moment.new("19:00", "arrival"), Ara4052::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4052.tasks_done(tasks)}/#{tasks.size} (#{Ara4052.progress(Ara4052.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4052.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4052.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4052.budget_share(195.5, guests.size)}"
puts Ara4052.retrospective(moments, lang)
puts Ara4052.welcome("Allyson", lang)
