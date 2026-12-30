# Command-line demo for ARA 6105 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6105"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6105.summary(lang)
puts Ara6105::FUNC[lang]
puts Ara6105.privacy_note(lang)
puts
puts "== Ideas =="
Ara6105::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6105.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6105.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6105.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6105.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6105.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6105.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6105.collection_progress(18, 24)}%"
tasks = [Ara6105::Task.new("bookings", true), Ara6105::Task.new("pack")]
records = [Ara6105::Record.new("beach kit", 1, true), Ara6105::Record.new("documents", 1)]
moments = [Ara6105::Moment.new("09:00", "start"), Ara6105::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6105.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6105.checked_count(records)}/#{records.size}"
puts Ara6105.retrospective(moments, lang)
