# Command-line demo for ARA 5755 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5755"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5755.summary(lang)
puts Ara5755.privacy_note(lang)
puts
puts "== Ideas =="
Ara5755::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5755.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5755.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5755.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5755::Task.new("venue", true), Ara5755::Task.new("cake")]
guests = [Ara5755::Guest.new("Ana", 1, true), Ara5755::Guest.new("Bob", 1)]
moments = [Ara5755::Moment.new("19:00", "arrival"), Ara5755::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5755.tasks_done(tasks)}/#{tasks.size} (#{Ara5755.progress(Ara5755.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5755.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5755.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5755.budget_share(195.5, guests.size)}"
puts Ara5755.retrospective(moments, lang)
puts Ara5755.welcome("Allyson", lang)
