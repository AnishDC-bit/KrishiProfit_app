// message.js - compose and inbox behavior
(function(){
  const current = JSON.parse(localStorage.getItem('currentUser')||'null');
  if(!current) location.href='index.html';

  const inboxEl = document.getElementById('inbox');
  const composeForm = document.getElementById('composeForm');
  const markAllRead = document.getElementById('markAllRead');

  function loadInbox(){
    const messages = JSON.parse(localStorage.getItem('mm_messages')||'[]');
    inboxEl.innerHTML = '';
    if(messages.length===0) inboxEl.innerHTML = '<li class="muted">Inbox empty</li>';
    messages.slice().sort((a,b)=>b.ts-a.ts).forEach(m=>{
      const li = document.createElement('li');
      li.style.display='flex';
      li.style.justifyContent='space-between';
      li.style.alignItems='center';
      const left = document.createElement('div');
      left.innerHTML = `<strong>${m.from}</strong> <small class="muted">to ${m.to}</small><div>${m.body}</div>`;
      const right = document.createElement('div');
      right.innerHTML = `<button class="btn small" onclick='toggleRead(${m.id})'>${m.read ? 'Mark Unread' : 'Mark Read'}</button>
                         <button class="btn small" onclick='replyMsg(${m.id})'>Reply</button>`;
      if(!m.read) left.style.background='#fff9ea';
      li.appendChild(left);
      li.appendChild(right);
      inboxEl.appendChild(li);
    });
  }

  window.toggleRead = function(id){
    const messages = JSON.parse(localStorage.getItem('mm_messages')||'[]');
    const m = messages.find(x=>x.id===id);
    if(!m) return;
    m.read = !m.read;
    localStorage.setItem('mm_messages', JSON.stringify(messages));
    loadInbox();
  };

  window.replyMsg = function(id){
    const messages = JSON.parse(localStorage.getItem('mm_messages')||'[]');
    const m = messages.find(x=>x.id===id);
    if(!m) return alert('Not found');
    const body = prompt(`Reply to ${m.from}`, `Re: ${m.body}`);
    if(!body) return;
    const newId = (messages.reduce((a,b)=>Math.max(a,b.id||0),0)) + 1;
    messages.push({
      id:newId, from: current.username, to: m.from, body, read:false, ts: Date.now()
    });
    localStorage.setItem('mm_messages', JSON.stringify(messages));
    loadInbox();
    alert('Reply saved (simulated).');
  };

  composeForm.addEventListener('submit', (e)=>{
    e.preventDefault();
    const to = document.getElementById('to').value.trim() || 'All';
    const body = document.getElementById('body').value.trim();
    if(!body) return;
    const messages = JSON.parse(localStorage.getItem('mm_messages')||'[]');
    const id = (messages.reduce((a,b)=>Math.max(a,b.id||0),0)) + 1;
    messages.push({id, from: current.username, to, body, read:false, ts:Date.now()});
    localStorage.setItem('mm_messages', JSON.stringify(messages));
    composeForm.reset();
    loadInbox();
    alert('Message sent (simulated).');
  });

  markAllRead && markAllRead.addEventListener('click', ()=>{
    const messages = JSON.parse(localStorage.getItem('mm_messages')||'[]');
    messages.forEach(m => m.read = true);
    localStorage.setItem('mm_messages', JSON.stringify(messages));
    loadInbox();
  });

  loadInbox();
})();
