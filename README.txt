NUKA SKINCARE - ASP.NET Web Forms (C#) + MS SQL Server
=======================================================
1. Open SQL Server Management Studio -> run Database/NukaDB.sql
2. Open Visual Studio -> File > Open > Web Site -> select this folder
3. Edit Web.config -> change Data Source=.\SQLEXPRESS to your server name
4. Press F5 (set Default.aspx as start page)

Pages : Default (Home), About, Gallery, Contact, Login, Registration
Master: Site.master (navbar, footer, session-aware login/logout)
Data  : Users (hashed passwords), ContactMessages, Products
Images: Put your own photos in /Images and update the file names (SVG demo art included).
