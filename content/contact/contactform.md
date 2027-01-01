+++
fragment = "contact"
date = "2017-09-10"
weight = 500
background = "success"
form_name = "general-contact"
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
