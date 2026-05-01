<!DOCTYPE html>
<html>
<head>
  <title>Rajasthan Study App Pro</title>
  <style>
    body {font-family:Arial;margin:0;background:#f4f4f4;}
    header {background:#ff6b00;color:white;padding:15px;text-align:center;}
    .container {padding:20px;}
    button {
      display:block;width:100%;margin:8px 0;padding:12px;
      background:#333;color:white;border:none;border-radius:6px;
    }
    input {width:100%;padding:10px;margin:10px 0;}
    .box {background:white;padding:15px;border-radius:10px;margin-top:15px;}
  </style>
</head>

<body>

<header>
  <h2>Rajasthan Study App PRO</h2>
</header>

<div class="container">

<div id="login">
  <h3>Login</h3>
  <input type="text" id="username" placeholder="Enter name">
  <button onclick="login()">Login</button>
</div>

<div id="menu" style="display:none;">
  <h3>Welcome <span id="user"></span></h3>

  <button onclick="show('history')">📚 History</button>
  <button onclick="show('geography')">🌍 Geography</button>
  <button onclick="show('culture')">🎭 Culture</button>
  <button onclick="show('quiz')">🧠 Quiz</button>
  <button onclick="show('progress')">📊 Progress</button>
  <button onclick="show('ai')">🤖 AI Chat</button>

  <div id="content" class="box"></div>
</div>

</div>

<script>

let score = 0;

// LOGIN + SAVE USER
function login() {
  let name = document.getElementById("username").value;
  if(name===""){ alert("Enter name"); return; }

  localStorage.setItem("user", name);

  document.getElementById("login").style.display="none";
  document.getElementById("menu").style.display="block";
  document.getElementById("user").innerText = name;
}

// AUTO LOGIN
window.onload = function() {
  let savedUser = localStorage.getItem("user");
  if(savedUser){
    document.getElementById("login").style.display="none";
    document.getElementById("menu").style.display="block";
    document.getElementById("user").innerText = savedUser;
  }
}

// SHOW CONTENT
function show(type) {
  let c = document.getElementById("content");

  if(type==="history"){
    c.innerHTML=`<h3>History</h3><p>Rajput, Mughal aur British period important hain.</p>`;
  }

  if(type==="geography"){
    c.innerHTML=`<h3>Geography</h3><p>Thar Desert, Luni river, hot climate.</p>`;
  }

  if(type==="culture"){
    c.innerHTML=`<h3>Culture</h3><p>Ghoomar, Kalbeliya, Gangaur festival.</p>`;
  }

  if(type==="quiz"){
    c.innerHTML=`
      <h3>Quiz</h3>

      <p>Rajasthan ka desert?</p>
      <button onclick="check(true)">Thar</button>
      <button onclick="check(false)">Sahara</button>
    `;
  }

  if(type==="progress"){
    let savedScore = localStorage.getItem("score") || 0;
    c.innerHTML=`<h3>Progress</h3><p>Your Score: ${savedScore}</p>`;
  }

  if(type==="ai"){
    c.innerHTML=`
      <h3>AI Chat</h3>
      <input id="q" placeholder="Ask something">
      <button onclick="askAI()">Ask</button>
      <p id="ans"></p>
    `;
  }
}

// QUIZ
function check(correct){
  if(correct){
    alert("Correct!");
    score++;
    localStorage.setItem("score", score);
  } else {
    alert("Wrong!");
  }
}

// AI
function askAI(){
  let q = document.getElementById("q").value.toLowerCase();
  let ans = document.getElementById("ans");

  if(q.includes("history")){
    ans.innerText="Rajasthan ka history Rajput aur Mughal se juda hai.";
  }
  else if(q.includes("geography")){
    ans.innerText="Thar Desert aur garam climate important hai.";
  }
  else if(q.includes("culture")){
    ans.innerText="Ghoomar aur Kalbeliya famous hain.";
  }
  else{
    ans.innerText="Advanced AI ke liye API connect karna padega.";
  }
}

</script>

</body>
</html>
