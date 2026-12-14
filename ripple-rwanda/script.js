const menuButton=document.querySelector(".menu-toggle");const navLinks=document.querySelector(".nav-links");
menuButton?.addEventListener("click",()=>{const open=navLinks.classList.toggle("open");menuButton.setAttribute("aria-expanded",String(open));menuButton.setAttribute("aria-label",open?"Close navigation":"Open navigation");});
navLinks?.querySelectorAll("a").forEach(a=>a.addEventListener("click",()=>{navLinks.classList.remove("open");menuButton?.setAttribute("aria-expanded","false");}));
function setLanguage(lang){document.documentElement.lang=lang;document.querySelectorAll("[data-en][data-rw]").forEach(el=>{el.textContent=el.dataset[lang];});document.querySelectorAll("[data-lang]").forEach(btn=>{const active=btn.dataset.lang===lang;btn.classList.toggle("active",active);btn.setAttribute("aria-pressed",String(active));});}
document.querySelectorAll("[data-lang]").forEach(btn=>btn.addEventListener("click",()=>setLanguage(btn.dataset.lang)));
