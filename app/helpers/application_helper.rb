module ApplicationHelper
  ALERT_CLASSES = {
    notice: "alert alert-info",
    success: "alert alert-success",
    error: "alert alert-warning",
    alert: "alert alert-danger"
  }.freeze

  # https://coderwall.com/p/jzofog/ruby-on-rails-flash-messages-with-bootstrap
  def flash_class(level)
    ALERT_CLASSES[level.to_sym]
  end
end
