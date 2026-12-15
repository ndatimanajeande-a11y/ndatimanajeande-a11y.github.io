const menuButton=document.querySelector(".menu-toggle");const navLinks=document.querySelector(".nav-links");
menuButton?.addEventListener("click",()=>{const open=navLinks.classList.toggle("open");menuButton.setAttribute("aria-expanded",String(open));menuButton.setAttribute("aria-label",open?"Close navigation":"Open navigation");});
navLinks?.querySelectorAll("a").forEach(a=>a.addEventListener("click",()=>{navLinks.classList.remove("open");menuButton?.setAttribute("aria-expanded","false");menuButton?.setAttribute("aria-label","Open navigation");}));
document.addEventListener("keydown",event=>{
 if(event.key==="Escape"&&navLinks?.classList.contains("open")){
  navLinks.classList.remove("open");menuButton?.setAttribute("aria-expanded","false");menuButton?.focus();
 }
});
function setLanguage(lang){document.documentElement.lang=lang;document.querySelectorAll("[data-en][data-rw]").forEach(el=>{el.textContent=el.dataset[lang];});document.querySelectorAll("[data-lang]").forEach(btn=>{const active=btn.dataset.lang===lang;btn.classList.toggle("active",active);btn.setAttribute("aria-pressed",String(active));});}
document.querySelectorAll("[data-lang]").forEach(btn=>btn.addEventListener("click",()=>setLanguage(btn.dataset.lang)));
const originalSetLanguage=setLanguage;
setLanguage=function(lang){
 originalSetLanguage(lang);
 document.querySelectorAll("[data-placeholder-en][data-placeholder-rw]").forEach(field=>{
  field.placeholder=field.dataset[lang==="rw"?"placeholderRw":"placeholderEn"];
 });
};

const pilotForm=document.getElementById("pilotForm");
pilotForm?.addEventListener("submit",event=>{
 event.preventDefault();
 if(!pilotForm.reportValidity())return;
 const data=new FormData(pilotForm);
 const value=key=>String(data.get(key)||"").trim();
 const message=[
 "Hello Ripple Rwanda. I would like to enquire about a possible delivery. I understand this is not a confirmed booking.",
 "Name: "+value("name"),
 "Phone: "+value("phone"),
 "Pickup: "+value("pickup"),
 "Destination: "+value("destination"),
 "Parcel: "+value("parcel"),
 "Please confirm whether this route can be supported, including availability, timing and final price. I understand Ripple is preparing its pilot."
 ].join("\n");
 const url="https://wa.me/250726591807?text="+encodeURIComponent(message);
 const opened=window.open(url,"_blank","noopener,noreferrer");
 if(!opened){window.location.href=url;return;}
 const help=document.getElementById("pilotFormHelp");
 help.textContent="WhatsApp should open with your enquiry. Review the message and tap Send. If it does not open, use the WhatsApp demo link above.";
});

/* Ripple AI is a transparent, rule-based website demo, not a connected AI model. */
const aiForm=document.getElementById("aiChatForm");
const aiInput=document.getElementById("aiChatInput");
const aiMessages=document.getElementById("aiMessages");
function addChatMessage(text,kind){const item=document.createElement("div");item.className=kind==="user"?"user-message":"ai-message";if(kind==="ai"){const label=document.createElement("b");label.textContent="Ripple AI";item.appendChild(label);}const p=document.createElement("p");p.textContent=text;item.appendChild(p);aiMessages.appendChild(item);aiMessages.scrollTop=aiMessages.scrollHeight;}
function rippleAnswer(question){const q=question.toLowerCase();const rw=document.documentElement.lang==="rw";if(/what is ripple|about ripple|ripple ni iki|ripple ikora iki|who are you/.test(q))return rw?"Ripple Rwanda irimo gutegura uburyo bwiza bwo guhuza ubucuruzi bw'imbere mu gihugu, abafatanyabikorwa batwara imizigo n'abakiliya. Dutangiriye mu myiteguro y'igerageza i Kigali. Ubutumwa bwo kuri WhatsApp ni ubusabe gusa, si booking yemejwe.":"Ripple Rwanda is building toward a more connected local delivery experience for businesses, delivery partners and customers, starting with pilot preparation in Kigali. A WhatsApp message is an enquiry, not a confirmed booking.";if(/partner|cooperat|collaborat|work with|sponsor|afatany|ubufatanye/.test(q))return rw?"Murakoze ku bushake bwo gufatanya na Ripple. Twifuza kuganira n'amakoperative y'abamotari, amasoko, ubucuruzi, ibigo n'abandi bafatanyabikorwa. Twandikire kuri WhatsApp +250 726 591 807. Ibiganiro ntibivuze ko habaye amasezerano yemejwe.":"We welcome conversations with rider cooperatives, market organizations, businesses, institutions and potential ecosystem partners. Message us on WhatsApp at +250 726 591 807 and tell us what kind of collaboration you have in mind. A conversation is not a confirmed agreement.";if(/future|vision|grow|expand|ahazaza|icyerekezo/.test(q))return rw?"Icyerekezo cya Ripple ni uguhuza ubucuruzi bw'imbere mu gihugu, abafatanyabikorwa batwara imizigo n'abakiliya mu buryo bworoshye kandi bwizewe. Tuzakura intambwe ku yindi, dushingiye ku myiteguro, ubufatanye n'ibyo abakiliya bakeneye.":"Our ambition is to connect local businesses, delivery partners and customers through a simpler, more dependable delivery experience. We intend to grow step by step, guided by operational readiness, strong partnerships and customer needs. ";if(/delivery|deliver|booking|send|parcel|request|gutwara|umuzigo|kohereza/.test(q))return rw?"Ohereza aho umuzigo uri, aho ujyanwa n'ibisobanuro byawo kuri WhatsApp +250 726 591 807. Ikipe izabanza kugenzura niba bishoboka n'igiciro. Ubutumwa si booking yemejwe.":"To enquire about a delivery, send the pickup point, destination and parcel details to WhatsApp +250 726 591 807. The team must check availability and price. A message is not a confirmed booking.";if(/price|cost|charge|igiciro|amafaranga/.test(q))return rw?"Igiciro ntikirashyirwa kuri sisitemu. Ikipe igomba kubanza kugenzura urugendo n'ibisabwa mbere yo kukubwira igiciro.":"Pricing is not automated yet. The team needs to review the route and parcel details before confirming any price.";if(/ai|chatbot|assistant/.test(q))return rw?"Ripple AI ni chatbot iri kuri uru rubuga gusa. Ikoresha ibisubizo byateguwe mbere, si AI nyayo kandi ntifata booking cyangwa ngo yohereze abamotari.":"Ripple AI is only the chatbot on this website. It uses pre-written replies, is not a connected AI model, and cannot book or dispatch deliveries.";return rw?"Nshobora kugufasha kumenya ibya Ripple, ubusabe bwo gutwara umuzigo cyangwa ubufatanye. Ushobora no kutwandikira kuri WhatsApp +250 726 591 807.":"I can help with basic questions about Ripple, delivery enquiries or partnerships. You can also contact the team on WhatsApp at +250 726 591 807.";}
function sendAiQuestion(value){const question=value.trim();if(!question)return;addChatMessage(question,"user");addChatMessage(rippleAnswer(question),"ai");}
aiForm?.addEventListener("submit",event=>{event.preventDefault();sendAiQuestion(aiInput.value);aiInput.value="";aiInput.focus();});
document.querySelectorAll("[data-ai-question]").forEach(button=>button.addEventListener("click",()=>sendAiQuestion(button.dataset.aiQuestion)));

/* User-controlled theme preference. */
const themeToggle=document.getElementById("themeToggle");
const themeLabel=themeToggle?.querySelector(".theme-label");
function applyTheme(theme){const dark=theme==="dark";document.documentElement.dataset.theme=dark?"dark":"light";if(themeToggle){themeToggle.setAttribute("aria-pressed",String(dark));themeToggle.setAttribute("aria-label",dark?"Switch to light theme":"Switch to dark theme");if(themeLabel)themeLabel.textContent=dark?"Light":"Dark";}}
let savedTheme="light";try{savedTheme=localStorage.getItem("ripple-theme")||"light";}catch(error){}
applyTheme(savedTheme);
themeToggle?.addEventListener("click",()=>{const next=document.documentElement.dataset.theme==="dark"?"light":"dark";applyTheme(next);try{localStorage.setItem("ripple-theme",next);}catch(error){}});


/* Floating website-help chat: opens only when a visitor asks for help. */
const chatLauncher=document.getElementById("siteChatLauncher");
const chatPanel=document.getElementById("siteChatPanel");
const chatClose=document.getElementById("siteChatClose");
function setChatOpen(open){if(!chatPanel||!chatLauncher)return;chatPanel.hidden=!open;chatLauncher.setAttribute("aria-expanded",String(open));if(open)document.getElementById("aiChatInput")?.focus();else chatLauncher.focus();}
chatLauncher?.addEventListener("click",()=>setChatOpen(chatPanel?.hidden));
chatClose?.addEventListener("click",()=>setChatOpen(false));
document.addEventListener("keydown",event=>{if(event.key==="Escape"&&chatPanel&&!chatPanel.hidden)setChatOpen(false);});
