module UsersHelper
  STATUS_NAMES = {
    "student" => "Студент",
    "teacher" => "Преподаватель",
    "lab_assistant" => "Лаборант",
    "other" => "Другое"
  }.freeze

  def status_name(code)
    STATUS_NAMES[code] || code
  end
end
