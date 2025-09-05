// schedule.js - manage meetings and notify everyone
(function(){
  const current = JSON.parse(localStorage.getItem('currentUser')||'null');
  if(!current) location.href='index.html';

  const meetingsKey = 'mm_meetings';
  const studentsKey = 'mm_students';

  const form = document.getElementById('schedForm');
  const notifyBtn = document.getElementById('notifyBtn');
  const list = document.getElementById('meetingsList');

  function loadMeetings(){
    const meetings = JSON.parse(localStorage.getItem(meetingsKey) || '[]');
    list.innerHTML = '';
    if(meetings.length===0) list.innerHTML = '<li class="muted">No meetings scheduled</li>';
    meetings.slice().sort((a,b)=>new Date(a.datetime)-new Date(b.datetime)).forEach(m=>{
      const li = document.createElement('li');
      const dt = new Date(m.datetime);
      li.innerHTML = `<strong>${m.title}</strong> — ${dt.toLocaleString()} @ ${m.place}
                      <div style="margin-top:6px">
                        <button class="btn small" onclick='editMeeting(${m.id})'>Edit</button>
                        <button class="btn small" onclick='deleteMeeting(${m.id})'>Delete</button>
                      </div>`;
      list.appendChild(li);
    });
  }

  window.editMeeting = function(id){
    const meetings = JSON.parse(localStorage.getItem(meetingsKey)||'[]');
    const m = meetings.find(x=>x.id===id);
    if(!m) return alert('Meeting not found');
    const title = prompt('Title', m.title);
    if(title===null) return;
    const datetime = prompt('DateTime (YYYY-MM-DDTHH:MM)', m.datetime);
    const place = prompt('Place', m.place);
    m.title = title; m.datetime = datetime; m.place = place;
    localStorage.setItem(meetingsKey, JSON.stringify(meetings));
    loadMeetings();
  };

  window.deleteMeeting = function(id){
    if(!confirm('Delete this meeting?')) return;
    let meetings = JSON.parse(localStorage.getItem(meetingsKey)||'[]');
    meetings = meetings.filter(m=>m.id!==id);
    localStorage.setItem(meetingsKey, JSON.stringify(meetings));
    loadMeetings();
  };

  form.addEventListener('submit', (e)=>{
    e.preventDefault();
    const title = document.getElementById('title').value.trim();
    const datetime = document.getElementById('datetime').value;
    const place = document.getElementById('place').value.trim();

    if(!title || !datetime) return alert('Provide title and date/time');

    const meetings = JSON.parse(localStorage.getItem(meetingsKey) || '[]');
    const id = (meetings.reduce((a,b)=>Math.max(a,b.id||0),0)) + 1;
    meetings.push({id,title,datetime,place,created:Date.now()});
    localStorage.setItem(meetingsKey, JSON.stringify(meetings));
    loadMeetings();
    form.reset();
    alert('Meeting saved.');
  });

  notifyBtn.addEventListener('click', ()=>{
    const meetings = JSON.parse(localStorage.getItem(meetingsKey) || '[]');
    if(meetings.length===0) return alert('No meetings to notify about.');
    const last = meetings[meetings.length-1];
    const students = JSON.parse(localStorage.getItem(studentsKey) || '[]');
    const messages = JSON.parse(localStorage.getItem('mm_messages') || '[]');
    const notificationText = `Meeting: ${last.title} on ${new Date(last.datetime).toLocaleString()} at ${last.place}`;
    // create a message per student (To simulate notify everyone)
    students.forEach(s=>{
      messages.push({
        id: (messages.reduce((a,b)=>Math.max(a,b.id||0),0)) + 1,
        from: 'teacher',
        to: s.name,
        body: notificationText,
        read: false,
        ts: Date.now()
      });
    });
    localStorage.setItem('mm_messages', JSON.stringify(messages));
    alert('Notification sent to all students (simulated).');
  });

  loadMeetings();
})();
