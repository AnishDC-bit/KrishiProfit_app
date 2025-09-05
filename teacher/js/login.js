// login.js - simple localStorage-based auth & demo account
(function(){
  const loginForm = document.getElementById('loginForm');
  const demoBtn = document.getElementById('demoBtn');
  const msg = document.getElementById('msg');

  const demoAccount = {
    email: 'teacher@example.com',
    username: 'teacher1',
    password: 'pass123'
  };

  // bootstrap demo data if not present
  function bootstrapDemoData(){
    if(!localStorage.getItem('mm_students')){
      const students = [
        {id:1, name:'Alice', email:'alice@mail.com', score:82},
        {id:2, name:'Bob',   email:'bob@mail.com', score:64},
        {id:3, name:'Celine',email:'celine@mail.com', score:48}
      ];
      localStorage.setItem('mm_students', JSON.stringify(students));
    }
    if(!localStorage.getItem('mm_messages')){
      const msgs = [
        {id:1,from:'Alice',to:'teacher',body:'Hello teacher',read:false,ts:Date.now()-1000*60*60},
        {id:2,from:'Bob',to:'teacher',body:'I will be late',read:false,ts:Date.now()-1000*60*30}
      ];
      localStorage.setItem('mm_messages', JSON.stringify(msgs));
    }
    if(!localStorage.getItem('mm_meetings')){
      localStorage.setItem('mm_meetings', JSON.stringify([]));
    }
    if(!localStorage.getItem('mm_users')){
      localStorage.setItem('mm_users', JSON.stringify([demoAccount]));
    }
  }

  bootstrapDemoData();

  demoBtn.addEventListener('click', () => {
    document.getElementById('email').value = demoAccount.email;
    document.getElementById('username').value = demoAccount.username;
    document.getElementById('password').value = demoAccount.password;
    msg.textContent = 'Demo credentials set — click Login';
  });

  loginForm.addEventListener('submit', (e) => {
    e.preventDefault();
    const email = document.getElementById('email').value.trim();
    const username = document.getElementById('username').value.trim();
    const password = document.getElementById('password').value;

    const users = JSON.parse(localStorage.getItem('mm_users') || '[]');

    // find or create user (behaviour: if user exists, validate; else create new)
    let user = users.find(u => u.email === email || u.username === username);
    if(user){
      if(user.password !== password){
        msg.textContent = 'Incorrect password';
        msg.style.color = 'var(--danger)';
        return;
      }
    } else {
      // create new teacher account
      user = { email, username, password };
      users.push(user);
      localStorage.setItem('mm_users', JSON.stringify(users));
    }

    localStorage.setItem('currentUser', JSON.stringify({email:user.email,username:user.username}));
    location.href = 'dashboard.html';
  });
})();
