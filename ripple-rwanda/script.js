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
document.querySelectorAll("[data-placeholder-en][data-placeholder-rw]").forEach(field=>{
 field.addEventListener("change",()=>{});
});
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
