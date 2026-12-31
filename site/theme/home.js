// Applies the theme that was chosen in the documentation, and copies the text beside a button.
try{const saved=localStorage.getItem('theme');if(saved)document.documentElement.dataset.theme=saved}catch{}
document.addEventListener('DOMContentLoaded',()=>{
for(const b of document.querySelectorAll('.copy')){
  const box=b.parentElement,said=box.querySelector('[role=alert]')
  b.hidden=false
  b.onclick=async()=>{
    b.disabled=true;said.textContent=''
    try{
      await navigator.clipboard.writeText(box.querySelector('code').textContent)
      b.classList.add('ok');b.setAttribute('aria-label','Copied')
      setTimeout(()=>{b.classList.remove('ok');b.removeAttribute('aria-label');b.disabled=false},1600)
    }catch{
      said.textContent='The browser blocked copying. Select the text and copy it.'
      b.disabled=false
    }
  }
}
})
