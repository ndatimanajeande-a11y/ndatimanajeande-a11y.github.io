const WA="https://wa.me/250726591807?text=";
const menuButton=document.querySelector(".menu-toggle");
const navLinks=document.querySelector(".nav-links");
menuButton?.addEventListener("click",()=>{const open=navLinks.classList.toggle("open");menuButton.setAttribute("aria-expanded",String(open));});
navLinks?.querySelectorAll("a").forEach(a=>a.addEventListener("click",()=>{navLinks.classList.remove("open");menuButton?.setAttribute("aria-expanded","false");}));
document.querySelectorAll("[data-partner]").forEach(link=>link.addEventListener("click",()=>{const type=link.dataset.partner;const select=document.getElementById("partnerType");if(select){select.value=type;}}));
const partnerForm=document.getElementById("partnerForm");
partnerForm?.addEventListener("submit",event=>{
 event.preventDefault();
 if(!partnerForm.reportValidity())return;
 const data=new FormData(partnerForm);
 const name=String(data.get("name")||"").trim();
 const organisation=String(data.get("organisation")||"").trim();
 const type=String(data.get("type")||"").trim();
 const contact=String(data.get("contact")||"").trim();
 const details=String(data.get("message")||"").trim();
 if(!name||!type||!contact){
  document.getElementById("formHelp").textContent="Please complete your name, partnership type and contact details.";
  return;
 }
 const message=[
 "Hello Ripple Rwanda. I would like to discuss a potential partnership.",
 "Name: "+name,
 "Organisation: "+(organisation||"Not provided"),
 "Partnership type: "+type,
 "Email or phone: "+contact,
 "How I would like to work together: "+(details||"I would like to discuss this with the team.")
 ].join("\n");
 const whatsappUrl=WA+encodeURIComponent(message);
 const link=document.createElement("a");
 link.href=whatsappUrl;
 link.target="_blank";
 link.rel="noopener noreferrer";
 link.hidden=true;
 document.body.appendChild(link);
 link.click();
 link.remove();
 const help=document.getElementById("formHelp");
 help.textContent="WhatsApp should open with your details. Review the message and tap Send. If it does not open, use this link: ";
 const fallback=document.createElement("a");
 fallback.href=whatsappUrl;
 fallback.target="_blank";
 fallback.rel="noopener noreferrer";
 fallback.textContent="Open your WhatsApp message";
 help.appendChild(fallback);
});

const bookingForm=document.getElementById("bookingForm");
bookingForm?.addEventListener("submit",event=>{
 event.preventDefault();
 if(!bookingForm.reportValidity())return;
 const data=new FormData(bookingForm);
 const get=name=>String(data.get(name)||"").trim();
 const fields={name:get("name"),phone:get("phone"),pickup:get("pickup"),destination:get("destination"),parcel:get("parcel"),date:get("date"),window:get("window"),notes:get("notes")};
 if(Object.entries(fields).some(([key,value])=>key!=="notes"&&!value)){
  document.getElementById("bookingHelp").textContent="Please complete all required delivery details before continuing.";
  return;
 }
 const message=[
 "Hello Ripple Rwanda. I would like to enquire about a possible delivery. I understand this is NOT a confirmed booking.",
 "Name: "+fields.name,
 "Phone: "+fields.phone,
 "Pickup: "+fields.pickup,
 "Destination: "+fields.destination,
 "Parcel: "+fields.parcel,
 "Preferred date: "+fields.date,
 "Preferred time: "+fields.window,
 "Extra instructions: "+(fields.notes||"None"),
 "Please confirm whether this request can be supported, including availability and final price. I understand the pilot is still being prepared."
 ].join("\n");
 const whatsappUrl=WA+encodeURIComponent(message);
 const link=document.createElement("a");
 link.href=whatsappUrl;link.target="_blank";link.rel="noopener noreferrer";link.hidden=true;
 document.body.appendChild(link);link.click();link.remove();
 const help=document.getElementById("bookingHelp");
 help.textContent="WhatsApp should open with your delivery enquiry. Review it and tap Send. If it does not open, use this link: ";
 const fallback=document.createElement("a");
 fallback.href=whatsappUrl;fallback.target="_blank";fallback.rel="noopener noreferrer";
 fallback.textContent="Open your WhatsApp delivery enquiry";
 help.appendChild(fallback);
});

/* Ripple AI is a multilingual, rule-based FAQ preview. It is not a connected generative AI service. */
(()=>{
 const launch=document.getElementById("chatLaunch"),panel=document.getElementById("chatPanel");if(!launch||!panel)return;
 const close=document.getElementById("chatClose"),log=document.getElementById("chatLog"),form=document.getElementById("chatForm"),input=document.getElementById("chatInput"),prompts=document.getElementById("chatPrompts"),subtitle=document.getElementById("chatSubtitle"),note=document.getElementById("chatNote");
 let lang="en";
 const copy={
 en:{subtitle:"Quick answers in your language",placeholder:"Ask about Ripple…",send:"Send",note:"Automated FAQ preview, not a live human agent or generative AI. Ripple is preparing a pilot and is not accepting confirmed bookings.",welcome:"Hello! I’m Ripple’s website assistant. Ask me about the partner model, proposed pricing, pilot readiness or how to contact the team.",prompts:["How does it work?","What are the prices?","Is Ripple operating?","How can I partner?","Contact details"],work:"Ripple is preparing a scheduled delivery concept. Vendors would request a delivery through WhatsApp, receive a route-based price, and use a documented handover with a partner rider. The service is not operating yet.",price:"Proposed pilot prices: 2,000 RWF up to 5 km; 3,000 RWF for 5–11 km; and 4,500 RWF above 11 km. These are not guaranteed quotes. The route, final price and availability must be confirmed by the team.",live:"Not yet. Ripple is in pilot preparation and partner conversations. The site is live, but delivery operations and bookings are not active. RURA licensing and operational readiness checks must come first.",safety:"The proposed pilot may use tamper-evident seals, pickup and arrival photos, and WhatsApp location updates. A damage-cover proposal up to 20,000 RWF is not active insurance or a guarantee.",partner:"Ripple is speaking with rider cooperatives, markets and boutiques, investors and funders, and corporate or NGO partners. Use the partner form on this page to send an introduction through WhatsApp.",contact:"WhatsApp: +250 726 591 807. Email: ripplerwanda01@gmail.com. Instagram: @ripplerw1. Kigali, Rwanda.",unknown:"I can help with the operating model, proposed prices, pilot readiness, safety and partnership enquiries. Please use the partner form or WhatsApp +250 726 591 807 for a specific discussion."},
 rw:{subtitle:"Ibisubizo byihuse mu rurimi rwawe",placeholder:"Baza ibya Ripple…",send:"Ohereza",note:"Iyi ni porogaramu isubiza ibibazo byateguwe. Si umuntu uri kuri murandasi cyangwa AI ivugana n’abantu ku buryo bwuzuye. Ripple irimo kwitegura igerageza kandi ntirakira booking zemejwe.",welcome:"Muraho! Ndi umufasha wa Ripple kuri website. Mubaze ibijyanye n’imikorere y’umushinga, ibiciro biteganyijwe, kwitegura igerageza cyangwa uko mwavugana n’ikipe.",prompts:["Ikora ite?","Ibiciro ni ibihe?","Ripple yatangiye?","Twafatanya dute?","Aho twabandikira"],work:"Ripple irimo gutegura uburyo bwo gutwara imizigo ku ngengabihe. Abacuruzi bazajya bandikira kuri WhatsApp, bahabwe igiciro cy’urugendo, hanyuma umuzigo uhabwe umukozi w’umufatanyabikorwa. Serivisi ntiratangira gukora.",price:"Ibiciro biteganyijwe mu igerageza: 2,000 RWF kugeza kuri km 5; 3,000 RWF hagati ya km 5 na 11; na 4,500 RWF hejuru ya km 11. Si ibiciro byemejwe. Ikipe izabanza kwemeza inzira, igiciro n’uko serivisi iboneka.",live:"Oya. Ripple iracyitegura igerageza kandi irimo kuganira n’abafatanyabikorwa. Website iri ku murongo ariko serivisi yo gutwara imizigo n’ubusabe bwo kuyitwara ntibiratangira. Igenzura rya RURA n'iryo kwitegura gukora bigomba kubanza.",safety:"Mu igerageza riteganyijwe hashobora gukoreshwa kashe, amafoto yo kwakira no kugeza umuzigo, n'ubutumwa bwa WhatsApp bwerekana aho umuzigo ugeze. Amafaranga agera kuri 20,000 RWF yo kwishyura ibyangiritse ni igitekerezo gusa, si ubwishingizi bukora.",partner:"Ripple irimo kuganira n’amakoperative y’abamotari, amasoko n’amaduka, abashoramari n’abaterankunga, ndetse n’imiryango n’ibigo. Koresha form iri kuri uru rubuga wohereze ubutumwa kuri WhatsApp.",contact:"WhatsApp: +250 726 591 807. Email: ripplerwanda01@gmail.com. Instagram: @ripplerw1. Kigali, Rwanda.",unknown:"Nshobora kugusobanurira imikorere, ibiciro biteganyijwe, kwitegura igerageza, umutekano cyangwa ubufatanye. Koresha form iri kuri uru rubuga cyangwa WhatsApp +250 726 591 807."},
 fr:{subtitle:"Des réponses rapides dans votre langue",placeholder:"Posez une question sur Ripple…",send:"Envoyer",note:"Aperçu FAQ automatisé, ni agent humain en direct ni IA générative. Ripple prépare un projet pilote et n’accepte pas encore de réservations confirmées.",welcome:"Bonjour ! Je suis l’assistant du site Ripple. Posez vos questions sur le modèle de partenariat, les tarifs proposés, le projet pilote ou les coordonnées de l’équipe.",prompts:["Comment ça marche ?","Quels sont les tarifs ?","Ripple fonctionne-t-il ?","Comment devenir partenaire ?","Coordonnées"],work:"Ripple prépare un concept de livraison à horaires planifiés. Les vendeurs feraient une demande par WhatsApp, recevraient un tarif selon le trajet, puis remettraient le colis à un partenaire livreur. Le service n’est pas encore opérationnel.",price:"Tarifs proposés pour le projet pilote : 2 000 RWF jusqu’à 5 km ; 3 000 RWF entre 5 et 11 km ; et 4 500 RWF au-delà de 11 km. Ce ne sont pas des devis garantis. L’équipe doit confirmer le trajet, le prix final et la disponibilité.",live:"Pas encore. Ripple prépare son projet pilote et échange avec des partenaires. Le site est en ligne, mais les livraisons et réservations ne sont pas actives. Les vérifications réglementaires auprès de la RURA et la préparation opérationnelle doivent d’abord être terminées.",safety:"Le projet pilote pourrait utiliser des scellés, des photos au retrait et à l’arrivée, ainsi que des mises à jour de localisation sur WhatsApp. Une couverture proposée jusqu’à 20 000 RWF n’est pas une assurance active ni une garantie.",partner:"Ripple échange avec des coopératives de motards, des marchés et boutiques, des investisseurs et bailleurs, ainsi que des entreprises et ONG. Utilisez le formulaire de partenariat sur cette page pour envoyer une introduction par WhatsApp.",contact:"WhatsApp : +250 726 591 807. E-mail : ripplerwanda01@gmail.com. Instagram : @ripplerw1. Kigali, Rwanda.",unknown:"Je peux répondre aux questions sur le modèle, les tarifs proposés, le projet pilote, la sécurité et les partenariats. Utilisez le formulaire ou WhatsApp au +250 726 591 807."}
 };
 function add(text,who){const el=document.createElement("div");el.className="chat-message "+who;el.textContent=text;log.appendChild(el);log.scrollTop=log.scrollHeight;}
 function answer(key,label){if(label)add(label,"user");add(copy[lang][key]||copy[lang].unknown,"bot");}
 function renderPrompts(){prompts.replaceChildren();const keys=["work","price","live","partner","contact"];copy[lang].prompts.forEach((label,i)=>{const b=document.createElement("button");b.type="button";b.textContent=label;b.addEventListener("click",()=>answer(keys[i],label));prompts.appendChild(b);});}
 function setLang(next){lang=next;document.querySelectorAll("[data-chat-lang]").forEach(b=>{const active=b.dataset.chatLang===lang;b.classList.toggle("active",active);b.setAttribute("aria-pressed",String(active));});panel.lang=lang;subtitle.textContent=copy[lang].subtitle;input.placeholder=copy[lang].placeholder;form.querySelector("button").textContent=copy[lang].send;note.textContent=copy[lang].note;log.replaceChildren();add(copy[lang].welcome,"bot");renderPrompts();}
 function detect(q){const s=q.toLowerCase();if(/price|cost|tarif|prix|igiciro|amafaranga|km/.test(s))return"price";if(/live|operat|book|booking|started|start|yatangiye|akazi|fonctionne|actif|livraison/.test(s))return"live";if(/safe|damage|seal|security|umutekano|yangirit|kashe|assurance|sécur|endommag/.test(s))return"safety";if(/partner|cooperat|market|invest|fund|ngo|fatanya|ubufatanye|partenaire/.test(s))return"partner";if(/contact|whatsapp|email|instagram|vugisha|wandikira|joindre/.test(s))return"contact";if(/how|work|process|ikora|uko|fonction|comment/.test(s))return"work";return"unknown";}
 form.addEventListener("submit",e=>{e.preventDefault();const q=input.value.trim();if(!q)return;answer(detect(q),q);input.value="";});
 document.querySelectorAll("[data-chat-lang]").forEach(b=>b.addEventListener("click",()=>setLang(b.dataset.chatLang)));
 launch.addEventListener("click",()=>{const opening=panel.hidden;panel.hidden=!opening;launch.setAttribute("aria-expanded",String(opening));if(opening)input.focus();});
 close.addEventListener("click",()=>{panel.hidden=true;launch.setAttribute("aria-expanded","false");launch.focus();});setLang("en");
})();