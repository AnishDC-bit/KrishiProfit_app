// dashboard.js - works for dashboard and home page (shared)
(function(){
  // redirect to login if no currentUser
  const current = JSON.parse(localStorage.getItem('currentUser')||'null');
  if(!current){
    location.href = 'index.html';
  }

  // common logout
  const logoutBtn = document.getElementById('logoutBtn');
  if(logoutBtn){
    logoutBtn.addEventListener('click', ()=>{
      localStorage.removeItem('currentUser');
      location.href = 'index.html';
    });
  }

  // fill welcome text if present
  const welcomeText = document.getElementById('welcomeText');
  if(welcomeText) welcomeText.textContent = `Welcome, ${current.username}`;

  // populate dashboard metrics
  const students = JSON.parse(localStorage.getItem('mm_students')||'[]');
  const messages = JSON.parse(localStorage.getItem('mm_messages')||'[]');
  const meetings = JSON.parse(localStorage.getItem('mm_meetings')||'[]');

  const studentsCount = document.getElementById('studentsCount');
  if(studentsCount) studentsCount.textContent = students.length;

  const upcomingCount = document.getElementById('upcomingCount');
  if(upcomingCount) upcomingCount.textContent = meetings.filter(m => new Date(m.datetime) > new Date()).length;

  const unreadCount = document.getElementById('unreadCount');
  if(unreadCount) unreadCount.textContent = messages.filter(m => !m.read).length;

  // recent messages list
  const recent = document.getElementById('recentMsgs');
  if(recent){
    messages.slice().sort((a,b)=>b.ts-a.ts).slice(0,5).forEach(m=>{
      const li = document.createElement('li');
      li.textContent = `${m.from}: ${m.body.substring(0,60)}`;
      recent.appendChild(li);
    });
    if(messages.length===0) recent.innerHTML = '<li class="muted">No messages yet</li>';
  }

  // Home page student table and simple analytics
  const studentsTableBody = document.querySelector('#studentsTable tbody');
  if(studentsTableBody){
    students.forEach((s,idx)=>{
      const tr = document.createElement('tr');
      tr.innerHTML = `<td>${idx+1}</td>
                      <td>${s.name}</td>
                      <td>${s.email}</td>
                      <td>${s.score ?? '-'}</td>
                      <td>
                        <button class="btn small" data-id="${s.id}" onclick="editStudent(${s.id})">Edit</button>
                        <button class="btn small" data-id="${s.id}" onclick="removeStudent(${s.id})">Remove</button>
                      </td>`;
      studentsTableBody.appendChild(tr);
    });
  }

  // analytics
  const avgScoreEl = document.getElementById('avgScore');
  const atRiskEl = document.getElementById('atRisk');
  if(avgScoreEl){
    const scores = students.map(s=>s.score||0);
    const avg = scores.length ? (scores.reduce((a,b)=>a+b,0)/scores.length).toFixed(1) : '-';
    avgScoreEl.textContent = avg;
    atRiskEl.textContent = students.filter(s => (s.score||0) < 50).length;
  }

  // functions for edit/remove available globally (simpler)
  window.editStudent = function(id){
    const students = JSON.parse(localStorage.getItem('mm_students')||'[]');
    const s = students.find(x=>x.id===id);
    if(!s) return alert('Student not found');
    const newName = prompt('Name', s.name);
    if(newName===null) return;
    const newEmail = prompt('Email', s.email) || s.email;
    const newScore = Number(prompt('Score (0-100)', s.score || 0) || s.score);
    s.name = newName; s.email = newEmail; s.score = newScore;
    localStorage.setItem('mm_students', JSON.stringify(students));
    location.reload();
  };

  window.removeStudent = function(id){
    if(!confirm('Remove student?')) return;
    let students = JSON.parse(localStorage.getItem('mm_students')||'[]');
    students = students.filter(s => s.id !== id);
    localStorage.setItem('mm_students', JSON.stringify(students));
    location.reload();
  };

  // Add student button (on Home)
  const addStudentBtn = document.getElementById('addStudentBtn');
  if(addStudentBtn){
    addStudentBtn.addEventListener('click', ()=>{
      const name = prompt('Student name');
      if(!name) return;
      const email = prompt('Email') || '';
      const score = Number(prompt('Score (0-100)', 0) || 0);
      const students = JSON.parse(localStorage.getItem('mm_students')||'[]');
      const id = (students.reduce((a,b)=>Math.max(a,b.id||0),0)) + 1;
      students.push({id,name,email,score});
      localStorage.setItem('mm_students', JSON.stringify(students));
      location.reload();
    });
  }
})();
