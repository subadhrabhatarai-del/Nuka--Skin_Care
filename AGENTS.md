# Project instructions

- Use plain ASP.NET Web Forms only; do not add NuGet packages.
- Never change a server control ID or event handler without updating the matching `.cs` and `.designer.cs` files.
- Do not edit `Web.config`, `Global.asax`, or `Database/` unless explicitly asked.
- Use parameterized SQL and salted password hashes. Validate input on both client and server. HTML-encode output.
- The design is finished. Do not restyle it; reuse the CSS variables in `:root`.
- Read only the files needed for the task and make the smallest change.
- Build before replying. Keep replies to 8 lines or fewer.
- Put database changes in a new idempotent script in `Database/`; the user runs it themselves.
