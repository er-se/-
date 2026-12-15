module PostsHelper
  CATEGORY_NAMES = {
    "auditorium" => "Аудитория",
    "lab" => "Лабораторная",
    "practice" => "Практика",
    "science" => "Наука",
    "other" => "Другое"
  }.freeze

  def category_name(code)
    CATEGORY_NAMES[code] || code
  end
end
