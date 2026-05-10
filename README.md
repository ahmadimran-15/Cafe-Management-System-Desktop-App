<h1 align="center">☕ CafeFlow — POS & Cafe Management Desktop App 🍽️</h1>

<p align="center">
  <em>A full-featured <strong>C# WinForms</strong> point-of-sale and cafe-management system for
  <strong>Admins, Cashiers, Chefs, Waiters & Riders</strong> — backed by <strong>SQL Server</strong>,
  with live sales charts, inventory, payments, feedback and printable receipts. ✨</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=c-sharp&logoColor=white" alt="C#">
  <img src="https://img.shields.io/badge/.NET%20Framework-4.7.2-512BD4?style=for-the-badge&logo=dotnet&logoColor=white" alt=".NET Framework">
  <img src="https://img.shields.io/badge/Windows%20Forms-WinForms-0078D6?style=for-the-badge&logo=windows&logoColor=white" alt="WinForms">
  <img src="https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL Server">
  <img src="https://img.shields.io/badge/LiveCharts-FF6F00?style=for-the-badge&logo=chartdotjs&logoColor=white" alt="LiveCharts">
  <img src="https://img.shields.io/badge/Visual%20Studio-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white" alt="Visual Studio">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/platform-Windows-0078D6?style=flat-square" alt="platform">
  <img src="https://img.shields.io/badge/UI-WinForms-blueviolet?style=flat-square" alt="ui">
  <img src="https://img.shields.io/badge/db-SQL%20Server-CC2927?style=flat-square" alt="db">
  <img src="https://img.shields.io/badge/roles-5%20(Admin%2FCashier%2FChef%2FWaiter%2FRider)-orange?style=flat-square" alt="roles">
  <img src="https://img.shields.io/badge/status-active-brightgreen?style=flat-square" alt="status">
  <img src="https://img.shields.io/badge/PRs-welcome-ff69b4?style=flat-square" alt="PRs">
  <img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="license">
  <img src="https://img.shields.io/badge/made%20with-%E2%9D%A4-red?style=flat-square" alt="made with love">
</p>

---

## 🌟 Overview

**CafeFlow** is a desktop **POS + management system** for cafés and small restaurants, built with **C# / Windows Forms** on **.NET Framework 4.7.2** and a **Microsoft SQL Server** backend.

It’s a **role-based** application — when a user logs in, the app reads their `category` from the `users` table and routes them to the right home screen:

- 👑 **Admin** → full back-office (users, payments, sales charts, inventory, POS).
- 💳 **Cashier** → POS, place order, inventory, salary.
- 👨‍🍳 **Chef** → recipes, orders, deliveries, inventory.
- 🧑‍💼 **Waiter** → tables, menu, salary.
- 🛵 **Rider** → deliveries, menu.

It also ships with **printable receipts** via `DGVPrinter`, **sales charts** via **LiveCharts**, **customer feedback**, **daily order tracking**, and a **multi-step item / payment workflow**.

---

## 📑 Table of Contents

- [✨ Features](#-features)
- [👥 User Roles](#-user-roles)
- [🧭 App Flow](#-app-flow)
- [🗄️ Database Schema](#%EF%B8%8F-database-schema)
- [📁 Project Structure](#-project-structure)
- [🛠️ Tech Stack](#%EF%B8%8F-tech-stack)
- [📋 Requirements](#-requirements)
- [⚙️ Setup & Run](#%EF%B8%8F-setup--run)
- [🔑 Default Test Logins](#-default-test-logins)
- [📲 Using the App](#-using-the-app)
- [🧰 Troubleshooting](#-troubleshooting)
- [🌱 Future Improvements](#-future-improvements)
- [📜 License](#-license)
- [👤 Author](#-author)

---

## ✨ Features

- 🔐 **Role-based login** (`User.cs`) — single login screen routes Admin / Cashier / Chef / Waiter / Rider to their own dashboards.
- 📝 **User registration** (`RegisterForm.cs` / `AddUsers.cs`) with first/last name, email, username, password, and category.
- 📋 **Inventory management** (`Inventory.cs` + `AddItems.cs` / `AddNEWItem.cs` / `ADD_Item2.cs` / `ADDitemok.cs`) — add, list, and remove items by category and price.
- 🍔 **Menu screen** (`Menu.cs`) — pulls items live from SQL Server.
- 🧾 **Place Order / POS** (`PlaceOrder.cs`, `Pos.cs`) — pick category → search → add → calculate total → save to `Orders` → print bill via **DGVPrinter**.
- 💳 **Payments** (`Payment.cs` + `AddPayment.cs`) — record method, total amount, account number, and timestamp into the `payments` table.
- 📈 **Sales analytics** (`Sales.cs`) — visual charts powered by **LiveCharts** / `LiveCharts.WinForms`.
- ⭐ **Customer feedback** (`AddFeedback.cs`) — store product, customer name, and review text.
- 💰 **Salary screen** (`Salary.cs`) and basic staff management.
- 🧱 **Centralized DB layer** (`DB.cs`) with `openConnection`, `closeConnection`, `getConnection` helpers.
- 🌐 **Global session state** (`Global.cs`) — keeps `UserID` and `Gusername` after login.
- 🖼️ Custom **resource set** under `Resources/` (icons for cashier, waiter, delivery, admin, and brand images).
- 🖨️ **Bill printing** through the bundled `DGVPrinter.cs` helper.
- 📦 Pre-wired NuGet stack: **MySql.Data**, **LiveCharts**, **BouncyCastle**, **SSH.NET**, **Sitecore.FakeDb** (for test data), and more.

---

## 👥 User Roles

| Role | Home Screen | Can Access |
|---|---|---|
| 👑 **Admin** | `Main.cs` | Inventory, Users, Payments, Sales, POS, Place Order, Logout |
| 💳 **Cashier** | `Cashier.cs` | POS, Inventory, Place Order, Salary |
| 👨‍🍳 **Chef** | `Chef.cs` | Inventory, Recipes, Place Order, Delivery |
| 🧑‍💼 **Waiter** | `Waiter.cs` | Menu, Table, Salary |
| 🛵 **Rider** | `Rider.cs` | Delivery, Menu, Salary |

The router lives in `User.cs` — it `SELECT`s the row from `users WHERE username = @usn`, reads the `category` column, and `Show()`s the matching role form.

---

## 🧭 App Flow

```
       ┌───────────────────────┐
       │ 🚀 Program.cs         │
       │   Application.Run     │
       │     (new User())      │
       └──────────┬────────────┘
                  ▼
       ┌───────────────────────┐
       │ 🔐 User.cs (Login)    │ ◀── 📝 RegisterForm.cs
       └──────────┬────────────┘
                  │  reads category from `users`
   ┌──────────────┼──────────────┬───────────────┬──────────────┐
   ▼              ▼              ▼               ▼              ▼
👑 Main      💳 Cashier      👨‍🍳 Chef       🧑‍💼 Waiter     🛵 Rider
   │              │              │               │              │
   ├─ Inventory   ├─ Pos         ├─ Recipe       ├─ Table       ├─ Delivery
   ├─ Users       ├─ PlaceOrder  ├─ Delivery     ├─ Menu        ├─ Menu
   ├─ Payment     ├─ Inventory   ├─ Inventory    └─ Salary      └─ Salary
   ├─ Sales (📊)  └─ Salary      └─ PlaceOrder
   ├─ Pos (POS)
   └─ PlaceOrder ──▶ 🖨️ DGVPrinter prints bill
                    💳 AddPayment writes to `payments`
                    ⭐ AddFeedback writes to `Feedback`
```

---

## 🗄️ Database Schema

The full schema lives in **`Database-setup/projectquery.sql`**. Core tables used by the app:

| Table | Purpose |
|---|---|
| `users` | Login + role (`firstname`, `lastname`, `emailaddress`, `username`, `password`, `category`). |
| `admin` | Optional admin-only accounts. |
| `items` | Menu items (`id`, `name`, `category`, `price`). |
| `Orders` | Placed orders (`OrderID`, `ItemName`, `Price`, `Quantity`, `Total`, `OrderDate`). |
| `payments` | Recorded payments (`payment_id`, `method`, `total_amount`, `accountNo`, `time`). |
| `Feedback` | Customer reviews (`FeedbackID`, `ProductName`, `CustomerName`, `FeedbackText`). |
| `cashiers` / `chefs` | Staff records with role-specific fields (specialty, salary…). |

> 🧪 The SQL file also contains the academic ER design (Cafe / Vendor / Menu / Reports / Transaction / Inventory / Category / Order / Items / OrderItem / Customer / Staff / Rewards / Staff_Transaction) used during the project’s database-design phase.

A seed insert is included:

```sql
INSERT INTO users (firstname, lastname, emailaddress, username, password, category) VALUES
('Zeeshan', 'Bashir', 'zeshanbashir897@gmail.com', 'admin',   'admin',       'admin'),
('Usman',   'Mehmood','usmanmehmood123@gmail.com','cashier', 'cashier123',  'cashier'),
('Usama',   'Imran',  'bob.smith@email.com',     'hello',   'securepass',  'chef');
```

---

## 📁 Project Structure

```
CafeFlow-POS-Desktop/
├── Program.cs                      # 🚀 Entry point → Application.Run(new User())
├── Global.cs                       # 🌐 Static session state (UserID, Gusername)
├── DB.cs                           # 🧱 SqlConnection helper (open/close/get)
├── DGVPrinter.cs                   # 🖨️ Receipt / DataGridView printing helper
│
├── User.cs / .Designer.cs / .resx          # 🔐 Login + role-based router
├── RegisterForm.cs                         # 📝 New user registration
├── Main.cs                                 # 👑 Admin dashboard
├── Cashier.cs                              # 💳 Cashier dashboard
├── Chef.cs                                 # 👨‍🍳 Chef dashboard
├── Waiter.cs                               # 🧑‍💼 Waiter dashboard
├── Rider.cs                                # 🛵 Rider dashboard
│
├── Inventory.cs                            # 📋 List + remove items
├── AddItems.cs / AddNEWItem.cs /
│   ADD_Item2.cs / ADDitemok.cs             # ➕ Variants of "Add Item" forms
├── Menu.cs                                 # 🍔 Live menu from `items`
├── PlaceOrder.cs                           # 🧾 POS order builder + printing
├── Pos.cs                                  # 💻 POS landing screen
├── Order.cs                                # 📦 Order list screen
├── Payment.cs / AddPayment.cs              # 💳 Payments table + add form
├── Sales.cs                                # 📈 Sales charts (LiveCharts)
├── Salary.cs                               # 💰 Staff salary screen
├── Recipe.cs                               # 🍳 Chef recipes screen
├── Table.cs                                # 🪑 Waiter tables screen
├── Delivery.cs                             # 🛵 Delivery screen
├── AddFeedback.cs                          # ⭐ Customer feedback form
├── Inbox.cs                                # 📬 Inbox screen
├── Info.cs                                 # ℹ️ Info / about screen
├── UpdateForm.cs                           # ✏️ Generic update form
├── Form1.cs                                # 🧪 Item-add prototype
│
├── Resources/                              # 🎨 Icons, brand images, role pictures
├── Properties/                             # ⚙️ AssemblyInfo, Resources, Settings
├── Database-setup/projectquery.sql         # 🗄️ Full SQL schema + seed data
│
├── App.config                              # 🔧 .NET 4.7.2 + binding redirects
├── packages.config                         # 📦 NuGet package list
├── restaurantSystem.csproj                 # 📦 Project file (WinExe, .NET 4.7.2)
└── restaurantSystem.sln                    # 🧩 Visual Studio solution
```

> 🧠 The internal namespace and assembly are still `restaurantSystem` from the original Visual Studio project — the brand name is **CafeFlow**.

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| 💻 **Language** | C# |
| 🎯 **Runtime** | .NET Framework **4.7.2** (`WinExe`) |
| 🪟 **UI** | Windows Forms (Designer + `.resx`) |
| 🗄️ **Database** | Microsoft **SQL Server** (`SQLEXPRESS`, DB `DataProject`) via `System.Data.SqlClient` |
| 📦 **NuGet** | `MySql.Data` 8.0.21, `LiveCharts` 0.9.7 + `LiveCharts.WinForms` 0.9.7.1 + `LiveCharts.Wpf` 0.9.7, `BouncyCastle` 1.8.3.1, `Google.Protobuf` 3.6.1, `SSH.NET` 2016.1.0, `Sitecore.FakeDb` 2.0.1, `K4os.*`, `System.Buffers/Memory/CompilerServices.Unsafe` |
| 🖨️ **Printing** | `DGVPrinter.cs` (DataGridView → printable receipt) |
| 🧪 **IDE** | Visual Studio 2019+ (Solution format 12.00) |

---

## 📋 Requirements

- 🪟 **Windows 10/11**
- 🧩 **Visual Studio 2019 / 2022** with the **".NET desktop development"** workload
- 🎯 **.NET Framework 4.7.2** developer pack
- 🗄️ **Microsoft SQL Server** — **LocalDB** or **SQL Server Express** (the connection string targets `ANONYMOUS\SQLEXPRESS`)
- 🛠️ **SQL Server Management Studio (SSMS)** for running `Database-setup/projectquery.sql`

---

## ⚙️ Setup & Run

### 1️⃣ Clone

```bash
git clone https://github.com/ahmadimran-15/CafeFlow-POS-Desktop.git
cd CafeFlow-POS-Desktop
```

### 2️⃣ Create the database

1. Open **SSMS** and connect to your local SQL Server instance.
2. Create a database called **`DataProject`**:

   ```sql
   CREATE DATABASE DataProject;
   GO
   USE DataProject;
   GO
   ```

3. Open `Database-setup/projectquery.sql` and run the parts you need (the `users`, `admin`, `payments`, `cashiers`, `chefs`, `items`, `Orders`, `Feedback` tables — and the seed `INSERT` for `users`).

### 3️⃣ Update the connection string

The connection string is hard-coded in **several places** as:

```csharp
"Data Source=ANONYMOUS\\SQLEXPRESS;Initial Catalog=DataProject;Integrated Security=True"
```

If your SQL Server instance name is different (e.g. `.\SQLEXPRESS` or `(localdb)\MSSQLLocalDB`), do a **global find & replace** across:

- `DB.cs`
- `User.cs`
- `Form1.cs`, `AddNEWItem.cs`, `ADDitemok.cs`, `PlaceOrder.cs`, `Menu.cs`, `Sales.cs` (and any other form you touch)

### 4️⃣ Open in Visual Studio

Double-click **`restaurantSystem.sln`**, restore NuGet packages (`Tools → NuGet Package Manager → Restore`), then hit **▶ Start** (F5).

---

## 🔑 Default Test Logins

The seed data in `projectquery.sql` ships these accounts (change them before any real use):

| Role | Username | Password |
|---|---|---|
| 👑 Admin | `admin` | `admin` |
| 💳 Cashier | `cashier` | `cashier123` |
| 👨‍🍳 Chef | `hello` | `securepass` |

> ⚠️ Passwords are stored in **plain text** in the schema — see [Future Improvements](#-future-improvements).

---

## 📲 Using the App

1. 🚀 Launch the app — the **Login (`User`)** screen appears first.
2. 🔐 Sign in with one of the seed accounts (or **Register** a new one).
3. 🎯 You’re routed to the dashboard for your role:
   - 👑 **Admin** → manage users, view sales charts, run inventory, take orders.
   - 💳 **Cashier** → take orders at the POS, manage inventory, view salary.
   - 👨‍🍳 **Chef** → see recipes, place orders, and mark deliveries.
   - 🧑‍💼 **Waiter** → manage tables, view the menu.
   - 🛵 **Rider** → see assigned deliveries.
4. 🧾 In **Place Order**, pick a category → search → add items → see the running total → save (`Orders` table) → 🖨️ print the receipt via **DGVPrinter**.
5. 💳 In **Payment / Add Payment**, record method, total, and account number — saved to `payments`.
6. 📈 In **Sales**, the LiveCharts visualization plots aggregated sales for the admin.
7. ⭐ Customers can leave a review through **AddFeedback**.

---

## 🧰 Troubleshooting

| 🚧 Problem | 💡 Fix |
|---|---|
| `A network-related error… cannot connect to server` | Update the connection string — your SQL Server instance name is probably not `ANONYMOUS\SQLEXPRESS`. |
| `Login failed for user` | Use **Windows Authentication** (`Integrated Security=True`) and make sure your Windows account has access to `DataProject`, or switch to SQL auth and add `User Id`/`Password` to the connection string. |
| `Invalid object name 'users'` | You created the DB but didn’t run the schema — run `Database-setup/projectquery.sql`. |
| `Could not load file or assembly 'MySql.Data'` | The `csproj` points to a hard-coded MySQL Connector path — install **MySQL Connector/NET 8.0.21** at the default location, or right-click the broken reference → remove → re-add via NuGet (`Install-Package MySql.Data -Version 8.0.21`). |
| `Could not load file or assembly 'LiveCharts.*'` | Right-click the solution → **Restore NuGet Packages**. |
| Build error: missing `.NET Framework 4.7.2` | Install the **4.7.2 Developer Pack** from Microsoft. |
| Receipt prints as blank | `DGVPrinter` only prints rows currently bound to your DataGridView — make sure items are loaded before printing. |
| Login form looks tiny on high-DPI displays | Right-click the EXE → **Properties → Compatibility → Change high DPI settings → Override scaling**. |

---

## 🌱 Future Improvements

- 🔒 **Hash passwords** (BCrypt / PBKDF2) instead of storing plaintext.
- 🧱 Move the connection string into **`App.config`** instead of being hard-coded in every form.
- 🧹 Consolidate the four duplicate "Add Item" forms (`AddItems`, `AddNEWItem`, `ADD_Item2`, `ADDitemok`) into a single reusable form.
- 🛡️ Switch all SQL to **parameterized commands** everywhere (a couple of screens still build queries by string concatenation).
- 🧪 Add **unit tests** (NUnit / xUnit) around the order-total math and DB layer.
- 🌐 Migrate to **.NET 8 + WinUI / WPF** for a modern UI and HiDPI support.
- 📦 Add a **MSI installer** so non-developers can install the app.
- 📊 Real-time **dashboard** with daily/weekly/monthly KPIs (revenue, top items, busiest hour).
- 🌗 **Dark theme** and a touch-friendly POS layout for tablets.
- 🌍 **Localization** (English + Urdu) and currency settings.

---

## 📜 License

Released under the **MIT License** — free to use, modify, and share. ❤️

---

## 👤 Author

<p>
  <strong>Ahmad Imran</strong><br>
  🐙 GitHub: <a href="https://github.com/ahmadimran-15">@ahmadimran-15</a>
</p>

<p align="center">
  ⭐ <em>If CafeFlow saved you from building a POS from scratch, please drop a star on the repo!</em> ⭐
</p>
