<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Apex Institute of Technology | B.Tech Portal v2.0</title>
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    }

    html {
      scroll-behavior: smooth;
    }

    body {
      color: #1e293b;
      background-color: #f8fafc;
      line-height: 1.6;
    }

    /* Top Announcement Bar */
    .announcement-bar {
      background: #059669;
      color: #ffffff;
      text-align: center;
      padding: 8px 16px;
      font-size: 0.88rem;
      font-weight: 600;
      letter-spacing: 0.2px;
    }

    /* Navigation */
    header {
      background: #064e3b;
      color: #ffffff;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 12px rgba(0, 0, 0, 0.15);
    }

    .nav-container {
      max-width: 1180px;
      margin: 0 auto;
      padding: 16px 24px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 16px;
    }

    .logo {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 1.25rem;
      font-weight: 700;
      letter-spacing: 0.4px;
      color: #ffffff;
      text-decoration: none;
    }

    nav ul {
      list-style: none;
      display: flex;
      gap: 24px;
      flex-wrap: wrap;
    }

    nav a {
      color: #d1fae5;
      text-decoration: none;
      font-weight: 500;
      font-size: 0.95rem;
      transition: color 0.2s;
    }

    nav a:hover {
      color: #34d399;
    }

    /* Hero Section */
    .hero {
      background: linear-gradient(135deg, #022c22 0%, #065f46 55%, #0d9488 100%);
      color: #ffffff;
      padding: 88px 24px;
      text-align: center;
    }

    .hero-content {
      max-width: 820px;
      margin: 0 auto;
    }

    .badge {
      display: inline-block;
      background: rgba(52, 211, 153, 0.2);
      color: #6ee7b7;
      border: 1px solid rgba(110, 231, 183, 0.4);
      padding: 6px 14px;
      border-radius: 999px;
      font-size: 0.85rem;
      font-weight: 600;
      margin-bottom: 18px;
    }

    .hero h1 {
      font-size: clamp(2rem, 4.5vw, 3.2rem);
      line-height: 1.2;
      margin-bottom: 18px;
    }

    .hero p {
      font-size: 1.1rem;
      color: #e2e8f0;
      margin-bottom: 32px;
    }

    .hero-buttons {
      display: flex;
      justify-content: center;
      gap: 16px;
      flex-wrap: wrap;
    }

    .btn-primary {
      background: #34d399;
      color: #022c22;
      padding: 13px 28px;
      border-radius: 10px;
      font-weight: 700;
      text-decoration: none;
      transition: transform 0.15s, background 0.2s;
    }

    .btn-primary:hover {
      background: #6ee7b7;
      transform: translateY(-2px);
    }

    .btn-outline {
      border: 1.5px solid #a7f3d0;
      color: #ffffff;
      padding: 13px 28px;
      border-radius: 10px;
      font-weight: 600;
      text-decoration: none;
      transition: background 0.2s, color 0.2s;
    }

    .btn-outline:hover {
      background: #ffffff;
      color: #064e3b;
    }

    /* Stats Strip */
    .stats {
      max-width: 1100px;
      margin: -36px auto 0;
      padding: 0 24px;
      position: relative;
      z-index: 2;
    }

    .stats-grid {
      background: #ffffff;
      border-radius: 16px;
      box-shadow: 0 12px 30px rgba(6, 78, 59, 0.12);
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      padding: 28px 20px;
      text-align: center;
      gap: 20px;
    }

    .stat-item h3 {
      font-size: 2rem;
      color: #059669;
      margin-bottom: 4px;
    }

    .stat-item p {
      font-size: 0.9rem;
      color: #64748b;
      font-weight: 500;
    }

    /* Shared Section Styling */
    section {
      max-width: 1180px;
      margin: 0 auto;
      padding: 72px 24px;
    }

    .section-title {
      text-align: center;
      margin-bottom: 44px;
    }

    .section-title h2 {
      font-size: 2rem;
      color: #0f172a;
      margin-bottom: 10px;
    }

    .section-title p {
      color: #64748b;
      max-width: 620px;
      margin: 0 auto;
    }

    /* Departments Grid */
    .dept-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 24px;
    }

    .dept-card {
      background: #ffffff;
      border-radius: 14px;
      padding: 26px;
      border: 1px solid #e2e8f0;
      box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
      transition: transform 0.2s, box-shadow 0.2s;
    }

    .dept-card:hover {
      transform: translateY(-4px);
      box-shadow: 0 14px 28px rgba(6, 78, 59, 0.1);
    }

    .dept-icon {
      width: 46px;
      height: 46px;
      border-radius: 12px;
      background: #ecfdf5;
      color: #059669;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 16px;
      font-weight: 700;
      font-size: 1.1rem;
    }

    .dept-card h3 {
      font-size: 1.15rem;
      color: #0f172a;
      margin-bottom: 8px;
    }

    .dept-card p {
      font-size: 0.92rem;
      color: #475569;
      margin-bottom: 14px;
    }

    .intake {
      font-size: 0.82rem;
      font-weight: 600;
      color: #047857;
      background: #d1fae5;
      padding: 4px 10px;
      border-radius: 6px;
      display: inline-block;
    }

    /* Placements & Facilities */
    .highlights {
      background: #ecfdf5;
      border: 1px solid #a7f3d0;
      border-radius: 20px;
      padding: 48px 32px;
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 28px;
    }

    .highlight-box h3 {
      color: #065f46;
      margin-bottom: 8px;
      font-size: 1.1rem;