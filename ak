<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>🌸 Student Wellness Pro</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    body {
      margin: 0;
      font-family: "Poppins", sans-serif;
      background: linear-gradient(135deg, #a18cd1 0%, #fbc2eb 100%);
      color: #333;
      transition: 0.5s;
    }
    .dark { background: #121212; color: #f0f0f0; }
    .overlay { background: rgba(255,255,255,0.9); min-height: 100vh; }
    .dark .overlay { background: rgba(18,18,18,0.95); }
    .container { max-width: 1000px; margin: auto; padding: 20px; }
    h1 { text-align: center; color: #4b0082; margin: 10px 0; }
    .dark h1 { color: #fbc2eb; }
    
    /* Navbar */
    nav {
      background: #4b0082;
      padding: 10px;
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 15px;
    }
    nav button {
      background: transparent;
      border: none;
      color: white;
      font-weight: bold;
      font-size: 15px;
      cursor: pointer;
      padding: 8px 15px;
      border-radius: 6px;
      transition: 0.3s;
    }
    nav button:hover { background: rgba(255,255,255,0.2); }

    /* Card */
    .card {
      background: white;
      border-radius: 15px;
      padding: 20px;
      margin: 20px 0;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      animation: fadeIn 1s ease;
    }
    .dark .card { background: #1f1f1f; }

    /* Buttons */
    .btn {
      padding: 10px 20px;
      border: none;
      border-radius: 25px;
      cursor: pointer;
      font-weight: bold;
      transition: 0.3s;
    }
    .btn-primary { background: #4b0082; color: white; }
    .btn-primary:hover { transform: scale(1.05); opacity: 0.9; }
    .btn-secondary { background: #ff7eb3; color: white; }
    .btn-secondary:hover { transform: scale(1.05); opacity: 0.9; }

    .mood-btns { display: flex; gap: 10px; justify-content: center; flex-wrap: wrap; }
    .mood-btns button { font-size: 22px; padding: 10px 18px; border-radius: 12px; border: none; cursor: pointer; }
    .mood-btns button.active { border: 2px solid #4b0082; background: #f3e8ff; }

    textarea { width: 100%; height: 80px; margin-top: 10px; padding: 10px; border-radius: 10px; }

    /* Journal entries */
    .entry-card { background: #f7f7ff; padding: 10px; border-radius: 10px; margin: 10px 0; }

    /* Fun facts */
    .fact-img { max-width: 100%; border-radius: 12px; margin: 10px 0; }

    /* Game area */
    #gameArea { height: 200px; background: #f0f8ff; border-radius: 12px; position: relative; overflow: hidden; }
    .smiley { position: absolute; font-size: 28px; cursor: pointer; }

    /* Memory game */
    .grid { display: grid; grid-template-columns: repeat(4, 80px); gap: 10px; justify-content: center; }
    .card-tile {
      width: 80px; height: 80px;
      background: #ddd; border-radius: 10px;
      display: flex; align-items: center; justify-content: center;
      font-size: 30px; cursor: pointer;
    }

    @keyframes fadeIn {
      from {opacity:0; transform: translateY(20px);}
      to {opacity:1; transform: translateY(0);}
    }
  </style>
</head>
<body>
  <div class="overlay">
    <nav>
      <button onclick="showPage('home')">🏠 Home</button>
      <button onclick="showPage('mood')">😊 Mood</button>
      <button onclick="showPage('journal')">📖 Journal</button>
      <button onclick="showPage('facts')">📚 Fun Facts</button>
      <button onclick="showPage('games')">🎮 Games</button>
      <button onclick="toggleTheme()">🎨 Theme</button>
    </nav>

    <div class="container">
      <h1>🌸 Student Wellness Pro</h1>

      <!-- Pages -->
      <div id="home" class="card page">
        <h3>Welcome 🌟</h3>
        <p id="quote"></p>
        <img id="motivationImg" class="fact-img" src="" alt="Motivation">
      </div>

      <div id="mood" class="card page" style="display:none;">
        <h3>How do you feel?</h3>
        <div class="mood-btns">
          <button data-mood="happy">😄</button>
          <button data-mood="neutral">😐</button>
          <button data-mood="sad">😔</button>
          <button data-mood="angry">😡</button>
          <button data-mood="anxious">😰</button>
        </div>
        <label>Intensity (1-10):</label>
        <input type="range" id="intensity" min="1" max="10" value="5">
        <textarea id="journalText" placeholder="Write your thoughts..."></textarea>
        <br><button class="btn btn-primary" onclick="saveEntry()">Save</button>
        <p id="suggestions"></p>
      </div>

      <div id="journal" class="card page" style="display:none;">
        <h3>📖 Your Journal</h3>
        <div id="entries"></div>
      </div>

      <div id="facts" class="card page" style="display:none;">
        <h3>📚 Fun Facts</h3>
        <div id="factBox"></div>
        <img id="factImg" class="fact-img">
        <button class="btn btn-secondary" onclick="showFact()">Next Fact</button>
      </div>

      <div id="games" class="card page" style="display:none;">
        <h3>🎮 Games</h3>
        <h4>Game 1: Catch the Smiley</h4>
        <div id="gameArea"></div>
        <p>Score: <span id="score">0</span></p>
        <button class="btn btn-primary" onclick="startGame()">Start</button>

        <h4>Game 2: Memory Flip</h4>
        <div id="memoryGame" class="grid"></div>
        <button class="btn btn-secondary" onclick="startMemory()">Start Memory Game</button>
      </div>
    </div>
  </div>

  <script>
    // Page navigation
    function showPage(id) {
      document.querySelectorAll('.page').forEach(p=>p.style.display="none");
      document.getElementById(id).style.display="block";
    }

    // Theme toggle
    function toggleTheme(){ document.body.classList.toggle("dark"); }

    // Motivational quote + image
    const quotes = [
      "Believe in yourself 🌟",
      "Small steps = Big changes 🚀",
      "Happiness is homemade 💖",
      "Your mind matters 🧠",
      "Breathe. Relax. Smile 😊"
    ];
    const imgs = [
      "https://picsum.photos/600/200?random=1",
      "https://picsum.photos/600/200?random=2",
      "https://picsum.photos/600/200?random=3"
    ];
    document.getElementById("quote").innerText = quotes[Math.floor(Math.random()*quotes.length)];
    document.getElementById("motivationImg").src = imgs[Math.floor(Math.random()*imgs.length)];

    // Mood check-in
    let selectedMood="neutral";
    document.querySelectorAll(".mood-btns button").forEach(btn=>{
      btn.onclick=()=>{ document.querySelectorAll(".mood-btns button").forEach(b=>b.classList.remove("active")); btn.classList.add("active"); selectedMood=btn.dataset.mood; }
    });
    function saveEntry(){
      let text=document.getElementById("journalText").value;
      let entry={mood:selectedMood,intensity:document.getElementById("intensity").value,text,date:new Date().toLocaleString()};
      let entries=JSON.parse(localStorage.getItem("entries")||"[]");
      entries.unshift(entry);
      localStorage.setItem("entries",JSON.stringify(entries));
      renderEntries();
      let sug="🌟 Stay strong!";
      if(entry.intensity<4) sug="😔 Take some rest.";
      if(entry.intensity>7) sug="🎉 Keep up the energy!";
      document.getElementById("suggestions").innerText=sug;
      document.getElementById("journalText").value="";
    }
    function renderEntries(){
      let entries=JSON.parse(localStorage.getItem("entries")||"[]");
      let c=document.getElementById("entries"); c.innerHTML="";
      entries.slice(0,5).forEach(e=>{
        let d=document.createElement("div"); d.className="entry-card"; d.innerHTML=`<b>${e.date}</b> Mood: ${e.mood} (${e.intensity}/10)<br>${e.text}`;
        c.appendChild(d);
      });
    } renderEntries();

    // Fun facts
    const facts=[
      {text:"💡 Smiling reduces stress.",img:"https://picsum.photos/400/200?random=11"},
      {text:"💡 Walking 10 mins boosts mood.",img:"https://picsum.photos/400/200?random=12"},
      {text:"💡 Water increases focus.",img:"https://picsum.photos/400/200?random=13"}
    ];
    function showFact(){
      let f=facts[Math.floor(Math.random()*facts.length)];
      document.getElementById("factBox").innerText=f.text;
      document.getElementById("factImg").src=f.img;
    }
    showFact();

    // Game 1
    let score=0, gameInterval;
    function startGame(){ score=0; document.getElementById("score").innerText=score; clearInterval(gameInterval); gameInterval=setInterval(spawnSmiley,1000);}
    function spawnSmiley(){
      const area=document.getElementById("gameArea"); area.innerHTML="";
      let s=document.createElement("div"); s.className="smiley"; s.innerText="😀";
      s.style.top=Math.random()*150+"px"; s.style.left=Math.random()*250+"px";
      s.onclick=()=>{score++; document.getElementById("score").innerText=score; s.remove();};
      area.appendChild(s); setTimeout(()=>{if(s.parentNode) s.remove();},900);
    }

    // Game 2 (Memory)
    const emojis=["😀","😎","😡","😰","😔","🙂"];
    let tiles=[],flipped=[],matched=[];
    function startMemory(){
      let grid=document.getElementById("memoryGame"); grid.innerHTML="";
      tiles=[...emojis,...emojis].sort(()=>0.5-Math.random());
      flipped=[]; matched=[];
      tiles.forEach((t,i)=>{let div=document.createElement("div");div.className="card-tile";div.dataset.index=i;div.onclick=()=>flip(i,div);grid.appendChild(div);});
    }
    function flip(i,div){
      if(flipped.length<2 && !matched.includes(i)){
        div.innerText=tiles[i]; flipped.push({i,div});
        if(flipped.length==2){
          if(tiles[flipped[0].i]==tiles[flipped[1].i]){
            matched.push(flipped[0].i,flipped[1].i);
            flipped=[]; if(matched.length==tiles.length) alert("🎉 You won!");
          } else {
            setTimeout(()=>{flipped.forEach(f=>f.div.innerText="");flipped=[];},800);
          }
        }
      }
    }
  </script>
</body>
</html>


