<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Apex Institute of Technology | B.Tech Portal v2.1</title>
  <!-- Google Fonts: Playfair Display, Plus Jakarta Sans & JetBrains Mono -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@500;600&family=Playfair+Display:wght@600;700;800&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    html {
      scroll-behavior: smooth;
    }

    body {
      font-family: 'Plus Jakarta Sans', 'Segoe UI', system-ui, -apple-system, sans-serif;
      color: #1e293b;
      background-color: #f8fafc;
      line-height: 1.65;
    }

    h1, h2, h3, h4, .logo {
      font-family: 'Playfair Display', Georgia, 'Times New Roman', serif;
      letter-spacing: -0.01em;
    }

    button, input, select {
      font-family: inherit;
    }

    /* Top Announcement Bar */
    .announcement-bar {
      background: #059669;
      color: #ffffff;
      text-align: center;
      padding: 9px 16px;
      font-family: 'JetBrains Mono', ui-monospace, Consolas, monospace;
      font-size: 0.8rem;
      font-weight: 500;
      letter-spacing: 0.04em;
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
      font-size: 1.38rem;
      font-weight: 700;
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
      font-size: 0.92rem;
      letter-spacing: 0.02em;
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
      max-width: 840px;
      margin: 0 auto;
    }

    .badge {
      display: inline-block;
      background: rgba(52, 211, 153, 0.2);
      color: #6ee7b7;
      border: 1px solid rgba(110, 231, 183, 0.4);
      padding: 6px 15px;
      border-radius: 999px;
      font-family: 'JetBrains Mono', ui-monospace, Consolas, monospace;
      font-size: 0.78rem;
      font-weight: 600;
      letter-spacing: 0.05em;
      text-transform: uppercase;
      margin-bottom: 20px;
    }

    .hero h1 {
      font-size: clamp(2.2rem, 5vw, 3.6rem);
      font-weight: 800;
      line-height: 1.14;
      margin-bottom: 20px;
    }

    .hero p {
      font-size: 1.1rem;
      font-weight: 400;
      color: #e2e8f0;
      max-width: 680px;
      margin: 0 auto 34px;
    }

    .hero-buttons {
      display: flex;
      justify-content: center;
      gap: 16px