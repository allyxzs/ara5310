# Command-line demo for ARA 5310 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5310"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5310.summary(lang)
puts Ara5310.privacy_note(lang)
puts
puts "== Ideas =="
Ara5310::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5310.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5310.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5310.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5310::Task.new("venue", true), Ara5310::Task.new("cake")]
guests = [Ara5310::Guest.new("Ana", 1, true), Ara5310::Guest.new("Bob", 1)]
moments = [Ara5310::Moment.new("19:00", "arrival"), Ara5310::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5310.tasks_done(tasks)}/#{tasks.size} (#{Ara5310.progress(Ara5310.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5310.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5310.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5310.budget_share(195.5, guests.size)}"
puts Ara5310.retrospective(moments, lang)
puts Ara5310.welcome("Allyson", lang)
