# Nuka Skincare

A premium, feminine skincare brand concept built in ASP.NET Web Forms on .NET Framework 4.8. The visual direction pairs cranberry red, warm ivory, and rose with a custom Nuka flower mark and original vector product artwork. It runs in Visual Studio 2022 and IIS Express.

## Requirements

- Visual Studio 2022 with the **ASP.NET and web development** workload
- .NET Framework 4.8 Developer Pack
- SQL Server LocalDB (usually included with Visual Studio), or SQL Server Express/Developer
- An internet connection for Google Fonts and the GSAP CDN. The site remains readable and usable when those assets are unavailable; motion falls back to standard page behavior.

## Open and run

1. Open `Nuka--Skincare.slnx` or `Nuka--Skincare.csproj` from this existing project directory.
2. Confirm the target is .NET Framework 4.8 and restore the existing NuGet packages if Visual Studio prompts.
3. Set `Default.aspx` as the start page and press **Ctrl+F5** or run with IIS Express.
4. Browse Home, About, Gallery, Contact, Login, Registration, and Bag from the shared header and footer.

## Database setup

1. In SQL Server Management Studio, connect to `(localdb)\MSSQLLocalDB` using Windows Authentication.
2. Execute `Database/NukaDB.sql` to create the database, users, contact messages, consultations, and sample product rows.
3. `Web.config` is configured for this LocalDB instance. For SQL Express, change `Data Source` to `.\SQLEXPRESS`.

Use `NukaDB.sql` for this project. `NukaSkincareDB.sql` is a legacy schema from an earlier version and does not match the current application tables.

Database setup is required for registration, login, and saving contact and consultation requests. The product list has sample fallback data if the database is unavailable.

## Motion and artwork

- GSAP 3 and ScrollTrigger animate the hero sequence, staggered scroll reveals, subtle visual parallax, and mobile menu entrance. The official GSAP documentation recommends explicitly registering plugins such as ScrollTrigger: [GSAP ScrollTrigger docs](https://gsap.com/docs/v3/Plugins/ScrollTrigger/).
- Reduced-motion preferences disable the GSAP effects. The CSS and gallery filter still work if the CDN is offline.
- Original SVG brand and product illustrations are stored in `Images/`; no third-party product photography is required.

## Features

- Responsive shared Master Page, accessible mobile navigation, and reading progress indicator
- Home, About, Gallery, Contact, Login, Registration, and Bag pages
- Session-based demo cart with quantity updates and an estimated total; no orders or payments
- Animated product category filters in the Gallery
- Browser and server-side form validation
- Parameterized SQL commands in `Helpers/Db.cs`
- Salted PBKDF2 password hashing for account passwords
- Session-based login and logout

Product names, descriptions, prices, brand statements, reviews, and practitioner profiles are illustrative brand-concept content. Newsletter submission is a visual demo and does not store email addresses. Consultation requests are saved for demonstration, but the site provides no medical advice or real consultations. The cart does not process orders or payments.

