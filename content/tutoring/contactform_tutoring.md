+++
fragment = "contact"
date = "2020-06-02"
weight = 200
background = "success"
form_name = "tutoring-inquiry"
button = "Send Message"
netlify = true

[message]
  success = "Thank you for contacting us!"

[fields.name]
  text = "Your Name *"

[fields.email]
  text = "Your Email *"

[fields.phone]
  text = "Your Phone *"

[fields.message]
  text = "Your Message *"

# Syna fills this field with the page URL.
[[fields.hidden]]
  name = "page"
+++
