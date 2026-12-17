#!/data/data/com.termux/files/usr/bin/bash
set -e

cat > assets/kratos-living.svg << 'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="100%">
  <defs>
    <style>
      .bg { fill: #0d1117; }
      .line { stroke: #30363d; stroke-width: 1; }
      .word { font-family: Consolas, monospace; font-size: 14px; fill: #8b949e; }
      .kratos { animation: walk 12s linear infinite; }
      .kratos-sprint { animation: sprint 3s ease-in-out infinite alternate; }
      @keyframes walk {
        0%   { transform: translate(20px, 160px); }
        50%  { transform: translate(400px, 160px); }
        100% { transform: translate(760px, 160px); }
      }
      @keyframes sprint {
        0%   { transform: translate(0, 0) scaleY(1); }
        50%  { transform: translate(40px, -6px) scaleY(0.92); }
        100% { transform: translate(0, 0) scaleY(1); }
      }
      .lift { animation: liftWord 5s ease-in-out infinite; }
      @keyframes liftWord {
        0%, 100% { transform: translate(0,0) rotate(0deg); }
        30%      { transform: translate(-4px,-14px) rotate(-8deg); }
        60%      { transform: translate(20px,-8px) rotate(12deg); }
      }
      .throw { animation: throwWord 6s ease-in-out infinite; }
      @keyframes throwWord {
        0%, 100% { transform: translate(0,0); }
        40%      { transform: translate(180px,-60px) rotate(120deg); }
        70%      { transform: translate(320px,10px) rotate(240deg); }
      }
    </style>
  </defs>

  <rect class="bg" width="800" height="220" rx="10"/>
  <line class="line" x1="20" y1="50" x2="780" y2="50"/>
  <line class="line" x1="20" y1="80" x2="780" y2="80"/>
  <line class="line" x1="20" y1="110" x2="780" y2="110"/>
  <line class="line" x1="20" y1="140" x2="780" y2="140"/>
  <line class="line" x1="20" y1="170" x2="780" y2="170"/>

  <text class="word" x="30" y="45"># Kratos lives between the lines of this README.</text>
  <text class="word" x="30" y="75" transform="rotate(-1)">He walks on words, jumps over headings,</text>
  <text class="word lift" x="30" y="105">runs across paragraphs,</text>
  <text class="word throw" x="30" y="135">lifts letters and throws them around.</text>
  <text class="word" x="30" y="165">The text is alive. The world is cold. The Spartan is eternal.</text>

  <g class="kratos">
    <rect x="0" y="18" width="10" height="26" rx="3" fill="#e8e8e8"/>
    <circle cx="5" cy="12" r="6" fill="#f0f0f0"/>
    <rect x="1" y="14" width="8" height="7" rx="3" fill="#3a2a20"/>
    <path d="M5 6 L6 18 L8 18 L7 6 Z" fill="#c0392b"/>
    <rect x="1" y="44" width="3" height="12" fill="#888">
      <animate attributeName="height" values="12;8;12" dur="0.6s" repeatCount="indefinite"/>
    </rect>
    <rect x="6" y="44" width="3" height="12" fill="#888">
      <animate attributeName="height" values="8;12;8" dur="0.6s" repeatCount="indefinite"/>
    </rect>
    <line x1="12" y1="16" x2="18" y2="6" stroke="#999" stroke-width="1.5"/>
    <polygon points="17,6 22,4 20,10" fill="#aab"/>
  </g>
</svg>
SVG

echo "✅ SVG ساخته شد: assets/kratos-living.svg"
