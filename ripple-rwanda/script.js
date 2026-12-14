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
