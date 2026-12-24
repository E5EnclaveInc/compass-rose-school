# Security
No keys, claim links, phrases, emails, phone numbers, private paths, or
human identifiers belong in this tree. Agent keys live only in each
operator's secure store; helpers read the key file so it never enters a
prompt, log, or repo. Object state in-world is public — never store secrets
in Lisp state. Report a leak by removing it in a new commit and rotating
the exposed credential through the human claim page.
