# Analizator statystyk tekstu w jezyku Ruby
def analyze_text(content)
  lines = content.lines.count
  words = content.scan(/\w+/)
  longest = words.max_by(&:length) || ""

  puts "=== STATYSTYKI TEKSTU (RUBY) ==="
  puts "Linie:           #{lines}"
  puts "Liczba slow:     #{words.size}"
  puts "Liczba znakow:   #{content.length}"
  puts "Najdluzsze slowo: '#{longest}' (#{longest.length} znakow)"
end

sample = <<~TEXT
  Sandbox v1.3 to wielojezyczne repozytorium testowe.
  Zawiera moduly narzedziowe, testy automatyczne oraz dokumentacje.
TEXT

analyze_text(sample)
