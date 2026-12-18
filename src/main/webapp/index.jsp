<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Modern Login Form</title>
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    }

    body {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #312e81 100%);
      overflow: hidden;
      position: relative;
      padding: 20px;
    }

    /* Decorative Floating Background Blobs */
    .bg-shape {
      position: absolute;
      border-radius: 50%;
      filter: blur(70px);
      opacity: 0.55;
      z-index: 0;
      animation: float 10s ease-in-out infinite alternate;
    }

    .shape-1 {
      width: 340px;
      height: 340px;
      background: #6366f1;
      top: -80px;
      left: -80px;
    }

    .shape-2 {
      width: 300px;
      height: 300px;
      background: #ec4899;
      bottom: -80px;
      right: -60px;
      animation-delay: 2s;
    }

    .shape-3 {
      width: 220px;
      height: 220px;
      background: #06b6d4;
      bottom: 20%;
      left: 15%;
      animation-delay: 4s;
    }

    @keyframes float {
      from { transform: translate(0, 0) scale(1); }
      to   { transform: translate(25px, -25px) scale(1.08); }
    }

    /* Glassmorphic Form Card */
    form {
      position: relative;
      z-index: 1;
      width: 100%;
      max-width: 400px;
      background: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(14px);
      border-radius: 20px;
      box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.45);
      overflow: hidden;
      border: 1px solid rgba(255, 255, 255, 0.3);
    }

    /* Top Graphic Header & Avatar */
    .imgcontainer {
      background: linear-gradient(135deg, #4f46e5, #7c3aed);
      padding: 32px 20px 24px;
      text-align: center;
      position: relative;
    }

    .imgcontainer::after {
      content: "";
      position: absolute;
      bottom: -1px;
      left: 0;
      width: 100%;
      height: 24px;
      background: rgba(255, 255, 255, 0.95);
      border-radius: 24px 24px 0 0;
    }

    .avatar-wrapper {
      width: 92px;
      height: 92px;
      margin: 0 auto 10px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.18);
      padding: 6px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .avatar {
      width: 100%;
      height: 100%;
      border-radius: 50%;
      background: #eef2ff;
    }

    .header-title {
      color: #ffffff;
      font-size: 1.25rem;
      font-weight: 600;
      letter-spacing: 0.3px;
      margin-bottom: 12px;
    }

    .container {
      padding: 12px 28px 24px;
    }

    label {
      display: block;
      font-size: 0.875rem;
      color: #334155;
      margin-bottom: 6px;
    }

    /* Input Fields with SVG Icons */
    .input-group {
      position: relative;
      margin-bottom: 18px;
    }

    .input-icon {
      position: absolute;
      left: 14px;
      top: 50%;
      transform: translateY(-50%);
      width: 18px;
      height: 18px;
      color: #64748b;
      pointer-events: none;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 12px 14px 12px 42px;
      border: 1.5px solid #cbd5e1;
      border-radius: 10px;
      font-size: 0.95rem;
      color: #0f172a;
      background: #f8fafc;
      transition: border-color 0.2s, box-shadow 0.2s, background 0.2s;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
      outline: none;
      border-color: #4f46e5;
      background: #ffffff;
      box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.15);
    }

    /* Login Button */
    button[type="submit"] {
      width: 100%;
      padding: 12px;
      background: linear-gradient(135deg, #4f46e5, #7c3aed);
      color: #ffffff;
      font-size: 1rem;
      font-weight: 600;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      box-shadow: 0 8px 16px -4px rgba(79, 70, 229, 0.45);
      transition: transform 0.15s ease, box-shadow 0.15s ease;
    }

    button[type="submit"]:hover {
      transform: translateY(-1px);
      box-shadow: 0 12px 20px -4px rgba(79, 70, 229, 0.55);
    }

    button[type="submit"]:active {
      transform: translateY(0);
    }

    .remember-label {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-top: 14px;
      font-size: 0.875rem;
      color: #475569;
      cursor: pointer;
    }

    .remember-label input[type="checkbox"] {
      accent-color: #4f46e5;
      width: 16px;
      height: 16px;
      cursor: pointer;
    }

    /* Footer Bar */
    .footer-container {
      background-color: #f1f5f9;
      padding: 16px 28px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      border-top: 1px solid #e2e8f0;
    }

    .cancelbtn {
      padding: 8px 16px;
      background-color: #fee2e2;
      color: #dc2626;
      border: 1px solid #fecaca;
      border-radius: 8px;
      font-weight: 600;
      font-size: 0.875rem;
      cursor: pointer;
      transition: background-color 0.2s, color 0.2s;
    }

    .cancelbtn:hover {
      background-color: #ef4444;
      color: #ffffff;
    }

    .psw {
      font-size: 0.875rem;
      color: #64748b;
    }

    .psw a {
      color: #4f46e5;
      text-decoration: none;
      font-weight: 600;
    }

    .psw a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>

  <!-- Animated Background Graphics -->
  <div class="bg-shape shape-1"></div>
  <div class="bg-shape shape-2"></div>
  <div class="bg-shape shape-3"></div>

  <form action="action_page.php" method="post">
    <div class="imgcontainer">
      <div class="avatar-wrapper">
        <!-- Custom SVG Avatar Graphic (replaces img_avatar2.png) -->
        <svg class="avatar" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="User Avatar">
          <circle cx="50" cy="50" r="50" fill="#e0e7ff"/>
          <circle cx="50" cy="38" r="18" fill="#4f46e5"/>
          <path d="M20 86 C20 66, 80 66, 80 86" fill="#4f46e5"/>
        </svg>
      </div>
      <div class="header-title">Welcome Back</div>
    </div>

    <div class="container">
      <label for="uname"><b>Username</b></label>
      <div class="input-group">
        <!-- User Icon -->
        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
          <circle cx="12" cy="7" r="4"></circle>
        </svg>
        <input type="text" id="uname" placeholder="Enter Username" name="uname" required>
      </div>

      <label for="psw"><b>Password</b></label>
      <div class="input-group">
        <!-- Lock Icon -->
        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
          <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
        </svg>
        <input type="password" id="psw" placeholder="Enter Password" name="psw" required>
      </div>

      <button type="submit">
        <span>Login</span>
        <!-- Arrow Icon -->
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <line x1="5" y1="12" x2="19" y2="12"></line>
          <polyline points="12 5 19 12 12 19"></polyline>
        </svg>
      </button>

      <label class="remember-label">
        <input type="checkbox" checked="checked" name="remember"> Remember me
      </label>
    </div>

    <div class="footer-container">
      <button type="button" class="cancelbtn">Cancel</button>
      <span class="psw">Forgot <a href="#">password?</a></span>
    </div>
  </form>

</body>
</html>