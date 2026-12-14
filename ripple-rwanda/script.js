const WA="https://wa.me/250726591807?text=";
const navButton=document.querySelector(".menu");
const navLinks=document.querySelector(".links");
navButton?.addEventListener("click",()=>{const open=navLinks.classList.toggle("open");navButton.setAttribute("aria-expanded",String(open));});
navLinks?.querySelectorAll("a").forEach(a=>a.addEventListener("click",()=>{navLinks.classList.remove("open");navButton?.setAttribute("aria-expanded","false");}));
const tier=document.getElementById("distanceTier");
const priceOutput=document.getElementById("calcPrice");
const savingOutput=document.getElementById("calcSaving");
const prices={"a":{price:2000,saving:3000,label:"Up to 5 km"},"b":{price:3000,saving:2000,label:"5–11 km"},"c":{price:4500,saving:500,label:"11 km+"}};
function updateQuote(){if(!tier)return;const item=prices[tier.value];priceOutput.textContent=item.price.toLocaleString("en-US")+" RWF";savingOutput.textContent=item.saving.toLocaleString("en-US")+" RWF illustrative difference";const message="Hello Ripple Rwanda. I would like to ask about a delivery. Distance tier: "+item.label+". Proposed price: "+item.price.toLocaleString("en-US")+" RWF. Please confirm the route, final price and availability.";document.getElementById("quoteLink").href=WA+encodeURIComponent(message);}
tier?.addEventListener("change",updateQuote);updateQuote();
document.querySelectorAll("[data-wa]").forEach(link=>{const msg=link.getAttribute("data-wa");link.href=WA+encodeURIComponent(msg);});

/* Ripple AI: multilingual, rule-based FAQ preview for static GitHub Pages. */
(()=>{
 const launch=document.getElementById("chatLaunch");
 const panel=document.getElementById("chatPanel");
 if(!launch||!panel)return;
 const close=document.getElementById("chatClose");
 const log=document.getElementById("chatLog");
 const form=document.getElementById("chatForm");
 const input=document.getElementById("chatInput");
 const prompts=document.getElementById("chatPrompts");
 const subtitle=document.getElementById("chatSubtitle");
 const note=document.getElementById("chatNote");
 let lang="en";
 const copy={
  en:{
   subtitle:"Quick answers in your language",placeholder:"Ask about Ripple…",send:"Send",note:"Automated FAQ preview, not a live human agent or generative AI. Ripple is not yet accepting delivery bookings.",
   welcome:"Hello! I’m Ripple’s website assistant. I can explain the concept, proposed prices, safety and pilot plans. What would you like to know?",
   prompts:["How does it work?","What are the prices?","Is Ripple live?","How can I contact you?"],
   work:"Ripple’s proposed process is: contact the team on WhatsApp, share the parcel and route details, receive a price and availability confirmation, then agree on the handover. The service is not operating yet.",
   price:"Proposed pilot prices: 2,000 RWF up to 5 km; 3,000 RWF for 5–11 km; and 4,500 RWF above 11 km. These are estimates, not confirmed quotes. The team must confirm each route and price.",
   live:"Not yet. This website is a live concept page, but Ripple is not currently accepting delivery bookings or dispatching riders. The team must complete regulatory checks and confirm pilot readiness first.",
   safety:"The proposed pilot may use parcel seals and pickup/arrival photos shared in WhatsApp. A damage-cover limit of up to 20,000 RWF is only a proposal, not active insurance or a guarantee.",
   contact:"You can reach the team on WhatsApp at +250 726 591 807, email ripplerwanda01@gmail.com, or Instagram @ripplerw1.",
   unknown:"I can help with how Ripple works, proposed prices, safety, pilot readiness or contact details. For a specific case, please message the team on WhatsApp: +250 726 591 807."
  },
  rw:{
   subtitle:"Ibisubizo byihuse mu rurimi rwawe",placeholder:"Baza ibya Ripple…",send:"Ohereza",note:"Iyi ni porogaramu isubiza ibibazo byateguwe. Si umuntu uri kuri murandasi cyangwa AI ishobora kuganira ku bintu byose. Ripple ntiratangira kwakira ubusabe bwo gutwara imizigo.",
   welcome:"Muraho! Ndi umufasha wo kuri website ya Ripple. Nshobora gusobanura uko umushinga uteye, ibiciro biteganyijwe, umutekano na gahunda y’igerageza. Wifuza kumenya iki?",
   prompts:["Ikora ite?","Ibiciro biteganyijwe ni ibihe?","Ripple yatangiye gukora?","Nabavugisha nte?"],
   work:"Uko biteganyijwe: wandikira Ripple kuri WhatsApp, ukohereza amakuru y’umuzigo n’aho uva n’aho ujya, ukamenyeshwa igiciro n’uko serivisi iboneka, hanyuma mukumvikana ku buryo bwo guhererekanya umuzigo. Serivisi ntiratangira gukora.",
   price:"Ibiciro biteganyijwe mu igerageza: 2,000 RWF kugeza kuri km 5; 3,000 RWF hagati ya km 5 na 11; na 4,500 RWF hejuru ya km 11. Ibi ni ibiciro by’agateganyo, si igiciro cyemejwe. Buri rugendo rugomba kubanza kwemezwa n’ikipe.",
   live:"Oya, ntiratangira. Website iri ku murongo kandi isobanura igitekerezo cya Ripple, ariko ntiturakira ubusabe bwo gutwara imizigo cyangwa ngo twohereze abatwara imizigo. Tugomba kubanza kurangiza igenzura ry’amategeko no kwemeza ko igerageza ryiteguye.",
   safety:"Mu igerageza riteganyijwe hashobora gukoreshwa kashe ku muzigo n’amafoto yo kuwakira no kuwugeza ku mukiriya, bigasangizwa kuri WhatsApp. Amafaranga agera kuri 20,000 RWF yo kwishyura ibyangiritse ni igitekerezo gusa, si ubwishingizi bukora cyangwa isezerano.",
   contact:"Wavugisha ikipe kuri WhatsApp: +250 726 591 807, kuri email ripplerwanda01@gmail.com, cyangwa kuri Instagram @ripplerw1.",
   unknown:"Nshobora kugusobanurira uko Ripple ikora, ibiciro biteganyijwe, umutekano, gahunda y’igerageza cyangwa uko watwandikira. Ku kibazo cyihariye, andikira ikipe kuri WhatsApp: +250 726 591 807."
  },
  fr:{
   subtitle:"Des réponses rapides dans votre langue",placeholder:"Posez une question sur Ripple…",send:"Envoyer",note:"Aperçu FAQ automatisé, pas un agent humain en direct ni une IA générative. Ripple n’accepte pas encore de commandes de livraison.",
   welcome:"Bonjour ! Je suis l’assistant du site Ripple. Je peux expliquer le concept, les tarifs proposés, la sécurité et le projet pilote. Que souhaitez-vous savoir ?",
   prompts:["Comment ça marche ?","Quels sont les tarifs ?","Ripple est-il opérationnel ?","Comment vous contacter ?"],
   work:"Le processus proposé : contacter l’équipe sur WhatsApp, envoyer les détails du colis et du trajet, recevoir une estimation et une confirmation de disponibilité, puis convenir de la remise du colis. Le service n’est pas encore opérationnel.",
   price:"Tarifs proposés pour le projet pilote : 2 000 RWF jusqu’à 5 km ; 3 000 RWF entre 5 et 11 km ; et 4 500 RWF au-delà de 11 km. Ce sont des estimations, pas des devis confirmés. Chaque trajet et tarif doit être confirmé par l’équipe.",
   live:"Pas encore. Le site est en ligne et présente le concept, mais Ripple n’accepte pas actuellement de commandes et n’envoie pas de livreurs. L’équipe doit d’abord terminer les vérifications réglementaires et confirmer que le projet pilote est prêt.",
   safety:"Le projet pilote pourrait utiliser des scellés et des photos au retrait et à la livraison, partagées sur WhatsApp. Une couverture proposée jusqu’à 20 000 RWF pour les dommages n’est qu’une proposition, pas une assurance active ni une garantie.",
   contact:"Contactez l’équipe sur WhatsApp au +250 726 591 807, par e-mail à ripplerwanda01@gmail.com ou sur Instagram @ripplerw1.",
   unknown:"Je peux répondre aux questions sur le fonctionnement de Ripple, les tarifs proposés, la sécurité, le projet pilote ou les contacts. Pour un cas précis, écrivez à l’équipe sur WhatsApp : +250 726 591 807."
  }
 };
 function addMessage(text,who){const node=document.createElement("div");node.className="chat-message "+who;node.textContent=text;log.appendChild(node);log.scrollTop=log.scrollHeight;}
 function renderPrompts(){prompts.replaceChildren();copy[lang].prompts.forEach((label,i)=>{const b=document.createElement("button");b.type="button";b.textContent=label;b.addEventListener("click",()=>ask(["work","price","live","contact"][i],label));prompts.appendChild(b);});}
 function setLanguage(next){lang=next;document.documentElement.lang=next==="rw"?"rw":next;document.querySelectorAll("[data-chat-lang]").forEach(b=>{const active=b.dataset.chatLang===lang;b.classList.toggle("active",active);b.setAttribute("aria-pressed",String(active));});subtitle.textContent=copy[lang].subtitle;input.placeholder=copy[lang].placeholder;form.querySelector("button[type=submit]").textContent=copy[lang].send;note.textContent=copy[lang].note;log.replaceChildren();addMessage(copy[lang].welcome,"bot");renderPrompts();}
 function detect(text){const s=text.toLowerCase();if(/price|cost|tarif|prix|igiciro|amafaranga|angahe|km/.test(s))return"price";if(/live|operat|book|booking|started|start|yatangiye|gutangira|akazi|fonctionne|actif|livraison/.test(s))return"live";if(/safe|damage|seal|security|umutekano|yangirit|kashe|assurance|sécur|endommag/.test(s))return"safety";if(/contact|whatsapp|email|instagram|vugisha|wandikira|parler|joindre/.test(s))return"contact";if(/how|work|process|ikora|uko|fonction|comment/.test(s))return"work";return"unknown";}
 function ask(intent,userText){if(userText)addMessage(userText,"user");addMessage(copy[lang][intent]||copy[lang].unknown,"bot");}
 form.addEventListener("submit",e=>{e.preventDefault();const value=input.value.trim();if(!value)return;ask(detect(value),value);input.value="";});
 document.querySelectorAll("[data-chat-lang]").forEach(b=>b.addEventListener("click",()=>setLanguage(b.dataset.chatLang)));
 launch.addEventListener("click",()=>{const opening=panel.hidden;panel.hidden=!opening;launch.setAttribute("aria-expanded",String(opening));if(opening)input.focus();});
 close.addEventListener("click",()=>{panel.hidden=true;launch.setAttribute("aria-expanded","false");launch.focus();});
 setLanguage("en");
})();
