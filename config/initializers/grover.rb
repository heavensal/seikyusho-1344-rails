Grover.configure do |config|
  config.options = {
    format: "A4",
    margin: {
      top: "20mm",
      bottom: "20mm",
      left: "18mm",
      right: "18mm"
    },
    print_background: true,
    prefer_css_page_size: true,
    launch_args: %w[--no-sandbox --disable-setuid-sandbox]
  }
end
