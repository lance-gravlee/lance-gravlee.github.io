---
title: "Contact"
---

::: {.contact}
I'm glad to hear from researchers, students, editors, and anyone else interested in this work. Send a message here; it comes straight to my inbox, and I'll reply by email.

```{=html}
<form id="contact-form" class="contact-form" action="https://api.web3forms.com/submit" method="POST" novalidate>
  <input type="hidden" name="access_key" value="4f202a0e-3456-409a-be1d-ac0f9a13d1df">
  <input type="hidden" name="subject" value="Message from lancegravlee.com">
  <input type="hidden" name="from_name" value="lancegravlee.com contact form">
  <input type="checkbox" name="botcheck" class="hp" tabindex="-1" autocomplete="off" aria-hidden="true">
  <div class="row two">
    <label><span>Name <span class="req" aria-hidden="true">*</span></span>
      <input type="text" name="name" id="cf-name" required autocomplete="name"></label>
    <label><span>Email <span class="req" aria-hidden="true">*</span></span>
      <input type="email" name="email" id="cf-email" required autocomplete="email"></label>
  </div>
  <label><span>Subject</span>
    <input type="text" name="topic" id="cf-topic"></label>
  <label><span>Message <span class="req" aria-hidden="true">*</span></span>
    <textarea name="message" id="cf-message" rows="7" required></textarea></label>
  <button type="submit" class="btn-pill">Send message</button>
  <p id="cf-status" class="cf-status" role="status" aria-live="polite"></p>
</form>
<script>
{
  const f = document.getElementById('contact-form');
  const st = document.getElementById('cf-status');
  const say = (t, bad) => { st.textContent = t; st.classList.toggle('bad', !!bad); };
  f.addEventListener('submit', async (e) => {
    e.preventDefault();
    if (!f.checkValidity()) { say('Please fill in your name, a valid email address, and a message.', true); return; }
    if (!/^https?:$/.test(location.protocol) || /claude\.ai|claudeusercontent/.test(location.hostname)) { say('This preview can\'t send messages; the form works on the live site.', true); return; }
    const btn = f.querySelector('button'); btn.disabled = true; say('Sending…');
    try {
      const r = await fetch(f.action, { method: 'POST', headers: { 'Accept': 'application/json' }, body: new FormData(f) });
      const j = await r.json();
      if (r.ok && j.success) { f.reset(); say('Thank you. Your message was sent.'); }
      else { say('Sorry, the message didn\'t go through. Please try again later.', true); }
    } catch (err) { say('Sorry, the message didn\'t go through. Please check your connection and try again.', true); }
    btn.disabled = false;
  });
}
</script>
```
:::
