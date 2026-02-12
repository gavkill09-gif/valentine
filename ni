<!DOCTYPE html>
<html>
<head>
  <title>Marie ❤️</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: pink;
      text-align: center;
      padding: 50px;
      overflow: hidden;
      color: #b3003b;
    }

    h1 {
      font-size: 45px;
      margin-bottom: 10px;
    }

    p {
      font-size: 22px;
      max-width: 600px;
      margin: 10px auto;
    }

    .box {
      background: rgba(255, 255, 255, 0.65);
      padding: 30px;
      border-radius: 20px;
      display: inline-block;
      margin-top: 30px;
    }

    button {
      font-size: 20px;
      padding: 12px 30px;
      border: none;
      border-radius: 12px;
      cursor: pointer;
      margin: 10px;
      transition: 0.2s;
    }

    #yesBtn {
      background: #ff004f;
      color: white;
    }

    #noBtn {
      background: white;
      color: #ff004f;
      border: 2px solid #ff004f;
      position: relative;
    }

    #yesBtn:hover {
      transform: scale(1.07);
    }

    /* Floating hearts */
    .heart {
      position: absolute;
      font-size: 25px;
      animation: floatUp 6s linear infinite;
      opacity: 0.7;
    }

    @keyframes floatUp {
      0% { transform: translateY(100vh); }
      100% { transform: translateY(-10vh); }
    }
  </style>
</head>

<body>

  <h1>Marie 💖</h1>
  <p>You make my life better just by being in it.</p>

  <div class="box">
    <h1>Will you be my Valentine? 💘</h1>

    <button id="yesBtn" onclick="yesClicked()">YES 💕</button>
    <button id="noBtn" onmouseover="moveNo()">NO 😭</button>

    <p id="message"></p>
  </div>

  <script>
    function yesClicked() {
      document.getElementById("message").innerHTML =
        "YAYYY 😭💖 I love you so much Marie. Happy Valentine’s Day!!!";
    }

    function moveNo() {
      let btn = document.getElementById("noBtn");

      let x = Math.random() * 250 - 125;
      let y = Math.random() * 250 - 125;

      btn.style.transform = `translate(${x}px, ${y}px)`;
    }

    // Create floating hearts
    function createHeart() {
      const heart = document.createElement("div");
      heart.classList.add("heart");
      heart.innerHTML = "❤️";

      heart.style.left = Math.random() * 100 + "vw";
      heart.style.animationDuration = (Math.random() * 3 + 4) + "s";

      document.body.appendChild(heart);

      setTimeout(() => {
        heart.remove();
      }, 7000);
    }

    setInterval(createHeart, 300);
  </script>

</body>
</html>