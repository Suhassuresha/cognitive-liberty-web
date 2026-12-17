const STORAGE_KEY = 'cognitive-liberty-web-v1';
const intentions = [
  'I choose growth, presence, and deep work over passive comfort.',
  'My attention is my most sacred resource. I invest it with intention.',
  'Today, I create more than I consume.',
  'Clarity begins where mindless scrolling ends.',
  'Small conscious pauses build an unconquerable mind.',
  'I direct my focus toward what expands my future self.'
];
const starter = {
  intention: intentions[0], futureSelf: 'I am becoming someone who creates with care and chooses presence.',
  goals: [
    {id: crypto.randomUUID(), title:'Make space for focused work', category:'Career', primary:true, done:false},
    {id: crypto.randomUUID(), title:'Move my body every day', category:'Health', primary:false, done:false},
    {id: crypto.randomUUID(), title:'Read before bed', category:'Learning', primary:false, done:false}
  ], entries:[], logs:[], apps:[
    {name:'Instagram', opens:3, cooldown:30, enabled:true},
    {name:'YouTube', opens:3, cooldown:30, enabled:true},
    {name:'Reddit', opens:3, cooldown:30, enabled:true},
    {name:'TikTok', opens:2, cooldown:30, enabled:true}
  ]
};
let data;
try { data = {...structuredClone(starter), ...JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}')}; }
catch { data = structuredClone(starter); }
let currentTab = 'home';
// Session timing stays in memory only. It is never added to localStorage or exports.
let activeSession = null;
let sessionTicker = null;
const main = document.querySelector('#main-content');
const modal = document.querySelector('#modal');
const esc = value => String(value ?? '').replace(/[&<>"']/g, c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const save = () => localStorage.setItem(STORAGE_KEY, JSON.stringify(data));
const today = () => new Date().toDateString();
const todayLogs = () => data.logs.filter(x=>new Date(x.date).toDateString()===today());
const refocused = logs => logs.filter(x=>x.choice==='pause'||x.choice==='alternative').length;
const percentage = logs => { const n=logs.filter(x=>x.choice!=='free').length; return n ? Math.round(refocused(logs)/n*100) : 0; };
const fmt = date => { const d=new Date(date); const prefix=d.toDateString()===today()?'Today':d.toDateString()===new Date(Date.now()-864e5).toDateString()?'Yesterday':d.toLocaleDateString(undefined,{month:'short',day:'numeric'}); return `${prefix}, ${d.toLocaleTimeString([],{hour:'numeric',minute:'2-digit'})}`; };
function heading(kicker,title,sub,action=''){return `<div class="page-heading"><div><p class="eyebrow">${kicker}</p><h1>${title}</h1><p class="subtitle">${sub}</p></div>${action}</div>`}
function card(content,cls=''){return `<section class="card ${cls}">${content}</section>`}
function render(){
  document.querySelectorAll('.tab').forEach(b=>b.classList.toggle('active',b.dataset.tab===currentTab));
  if(currentTab==='home') renderHome(); else if(currentTab==='journal') renderJournal(); else if(currentTab==='journey') renderJourney(); else renderSettings();
}
function renderHome(){
  const hour=new Date().getHours(), greet=hour<12?'Good morning,':hour<17?'Good afternoon,':hour<22?'Good evening,':'Good night,';
  const primary=data.goals.find(g=>g.primary&&!g.done)?.title || data.goals.find(g=>g.primary)?.title || 'Choose a focus goal';
  const logs=todayLogs(), rate=percentage(data.logs), mindfulness=`<button class="card quick-card" id="breathe"><span class="quick-icon">≋</span><span class="quick-copy"><strong>Quick Stillness</strong><span>Box breathing to reset your nervous system</span></span><span class="chevron">›</span></button>`;
  const goals=data.goals.map(g=>`<div class="card goal"><button class="goal-check ${g.done?'done':''}" data-done="${g.id}" aria-label="Mark ${esc(g.title)} ${g.done?'active':'done'}">${g.done?'✓':''}</button><div class="goal-copy"><strong>${esc(g.title)}</strong><span>${esc(g.category)}</span></div>${g.primary?'<span class="tag">Primary focus</span>':''}<button class="delete-button" data-delete-goal="${g.id}" aria-label="Delete goal">×</button></div>`).join('');
  main.innerHTML=heading('YOUR ATTENTION, YOUR CHOICE',greet,'Reclaim your sovereign attention.','<button class="avatar" data-tab="settings" aria-label="Settings">⚙</button>')+`<div class="stack">${mindfulness}${renderSessionTimer()}${card(`<div class="card-head"><span class="label">TODAY’S INTENTION</span><button class="text-button" id="change-intention">↻ Change intention</button></div><blockquote>“${esc(data.intention)}”</blockquote>`,'intention')}<div class="metric-row">${card(`<h3>Your focus</h3><div class="focus-stat"><strong>${rate}%</strong><span>${esc(primary)}</span></div><div class="progress"><i style="width:${rate}%"></i></div>`,'metric')}${card(`<h3>Today, so far</h3><strong>${refocused(logs)}</strong><span>mindful choices</span>`,'metric')}</div><h2 class="section-title">Your future self</h2>${card(`<div class="future"><span class="future-icon">✧</span><div class="future-copy"><strong>A note to remember</strong><p>${esc(data.futureSelf||'Write a short statement about the person you are becoming.')}</p></div><button class="text-button" id="edit-future">Edit</button></div>`)}<div class="card-head"><h2 class="section-title" style="margin:0">Your goals</h2><button class="small-button" id="add-goal">＋ Add goal</button></div><div class="goal-list">${goals||`<div class="card empty">Set one small intention for your future self.</div>`}</div>${card(`<div class="card-head"><span class="label">ALSO ON IPHONE</span></div><h2>Native iPhone app</h2><p class="subtitle">This project also includes an iPhone app. For local installs from Xcode, Developer Mode is required on iOS 16 and later. With a free Personal Team, the development provisioning profile expires after 7 days; rebuild and reinstall from Xcode when it expires. <a href="https://developer.apple.com/documentation/xcode/enabling-developer-mode-on-a-device/" target="_blank" rel="noopener">Developer Mode details</a> · <a href="https://developer.apple.com/help/account/basics/about-your-developer-account/" target="_blank" rel="noopener">Personal Team details</a>.</p>`,'iphone-note')}</div>`;
  bindSessionTimer();
  document.querySelector('#change-intention').onclick=()=>{const options=intentions.filter(x=>x!==data.intention);data.intention=options[Math.floor(Math.random()*options.length)];save();render();};
  document.querySelector('#add-goal').onclick=goalDialog;
  document.querySelector('#edit-future').onclick=futureDialog;
  document.querySelector('#breathe').onclick=breathingDialog;
  main.querySelectorAll('[data-done]').forEach(b=>b.onclick=()=>{const g=data.goals.find(x=>x.id===b.dataset.done);g.done=!g.done;if(g.done) data.logs.push({date:new Date().toISOString(),choice:'alternative'});save();render();toast(g.done?'A small step, noticed.':'Goal reopened.');});
  main.querySelectorAll('[data-delete-goal]').forEach(b=>b.onclick=()=>{data.goals=data.goals.filter(x=>x.id!==b.dataset.deleteGoal);save();render();});
}
function renderSessionTimer(){
 const permission=notificationPermission();
 const notifyLabel=permission==='granted'?'End notifications enabled':permission==='denied'?'Notifications blocked in browser':permission==='unsupported'?'Notifications unavailable':'Enable end notification';
 const notifyDisabled=permission==='denied'||permission==='unsupported'||permission==='granted'?'disabled':'';
 if(activeSession)return card(`<div class="card-head"><div><span class="label">SESSION IN PROGRESS</span><h2>${esc(activeSession.label)}</h2></div><span class="session-live" aria-label="Timer running"></span></div><div class="session-clock" id="session-clock" role="timer" aria-live="off">${formatRemaining(activeSession.endsAt-Date.now())}</div><p class="subtitle session-private">Temporary in this tab only. No timer history is saved.</p><button class="text-button" id="end-session">End session now</button>`,'session-card');
 return card(`<div class="card-head"><div><span class="label">A GENTLE BOUNDARY</span><h2>Mindful session timer</h2></div><span class="session-icon">◷</span></div><p class="subtitle session-private">Set a short session. The countdown stays in memory and is never saved or tracked.</p><div class="session-actions"><button class="primary-button" id="start-session">Start a session</button><button class="text-button notification-button" id="enable-notifications" ${notifyDisabled}>${notifyLabel}</button></div><p class="session-footnote">Keep this page open for the end alert. Notifications can appear while it’s in the background if your browser allows them.</p>`,'session-card');
}
function notificationPermission(){return !('Notification'in window)?'unsupported':Notification.permission}
function formatRemaining(ms){const seconds=Math.max(0,Math.ceil(ms/1000));return `${String(Math.floor(seconds/60)).padStart(2,'0')}:${String(seconds%60).padStart(2,'0')}`}
function bindSessionTimer(){
 const start=document.querySelector('#start-session');
 if(start)start.onclick=sessionDialog;
 const stop=document.querySelector('#end-session');
 if(stop)stop.onclick=()=>finishSession(false);
 const notify=document.querySelector('#enable-notifications');
 if(notify&&!notify.disabled)notify.onclick=async()=>{
   if(!('Notification'in window)){toast('This browser does not support notifications.');return}
   try{const result=await Notification.requestPermission();render();toast(result==='granted'?'End notification enabled.':'Notifications were not enabled.');}
   catch{toast('Could not enable browser notifications.');}
 };
 if(activeSession)updateSessionClock();
}
function sessionDialog(){
 showModal('Choose your session','Pick a small boundary that feels doable. Nothing about this timer is stored.',`<div class="field"><label for="session-label">Session for</label><select name="label" id="session-label"><option>Focused work</option><option>Reading</option><option>Screen break</option><option>Mindful pause</option></select></div><div class="field"><label for="session-minutes">Minutes</label><select name="minutes" id="session-minutes">${[5,10,15,20,25,30,45,60].map(n=>`<option value="${n}" ${n===25?'selected':''}>${n} minutes</option>`).join('')}</select></div><p class="session-footnote">The timer runs only while this page is open. Leaving or reloading the page ends the timer without saving a record.</p>`,form=>{activeSession={label:form.get('label'),endsAt:Date.now()+Number(form.get('minutes'))*60_000};modal.close();render();if(sessionTicker)clearInterval(sessionTicker);sessionTicker=setInterval(updateSessionClock,1000);});
}
function updateSessionClock(){
 if(!activeSession)return;
 const left=activeSession.endsAt-Date.now();
 const clock=document.querySelector('#session-clock');
 if(clock)clock.textContent=formatRemaining(left);
 if(left<=0)finishSession(true);
}
function finishSession(completed){
 if(!activeSession)return;
 const label=activeSession.label;
 activeSession=null;
 if(sessionTicker)clearInterval(sessionTicker);
 sessionTicker=null;
 if(completed&&notificationPermission()==='granted')try{new Notification('Your mindful session is complete',{body:`Your ${label.toLowerCase()} timer has ended. Take a breath before moving on.`});}catch{}
 render();
 if(completed){
  modal.innerHTML=`<div class="modal-inner"><span class="label">SESSION COMPLETE</span><h2 class="modal-title">Time for a gentle transition</h2><p class="modal-sub">Your ${esc(label.toLowerCase())} session is complete. Pause, notice how you feel, and choose what comes next.</p><div class="modal-actions"><button class="primary-button" id="dismiss-session">Done</button></div></div>`;
  modal.showModal();
  document.querySelector('#dismiss-session').onclick=()=>modal.close();
 }
}
function renderJournal(){
  const entries=[...data.entries].sort((a,b)=>b.date.localeCompare(a.date));
  const rows=entries.map(e=>card(`<div class="entry-head"><span class="mood">${esc(e.mood)}</span><time>${fmt(e.date)} · ${e.alignment}/5 alignment</time><button class="delete-button" data-delete-entry="${e.id}" aria-label="Delete entry">×</button></div><p>${esc(e.note||'A quiet moment, recorded.')}</p>`,'entry')).join('');
  main.innerHTML=heading('MAKE A MOMENT CLEARER','Journal','A few words can make a moment clearer.','<button class="avatar" id="write-entry" aria-label="Write entry">✎</button>')+`<div class="stack">${card('<strong>Today’s prompt</strong><p>What pulled at your attention today?</p>','prompt')}<div class="card-head"><h2 class="section-title" style="margin:0">Entries</h2><span class="subtitle" style="margin:0">${entries.length} ${entries.length===1?'entry':'entries'}</span></div><div class="entries">${rows||card('<div class="empty"><div class="empty-icon">✎</div><strong>No entries yet</strong>Give the day a little space. Start with one thing you noticed.<br><br><button class="primary-button" id="first-entry">Write a reflection</button></div>')}</div></div>`;
  document.querySelector('#write-entry')?.addEventListener('click',entryDialog);document.querySelector('#first-entry')?.addEventListener('click',entryDialog);
  main.querySelectorAll('[data-delete-entry]').forEach(b=>b.onclick=()=>{data.entries=data.entries.filter(e=>e.id!==b.dataset.deleteEntry);save();render();});
  document.querySelector('.prompt').onclick=entryDialog;
}
function renderJourney(){
  const week=Array.from({length:7},(_,i)=>{const d=new Date();d.setHours(0,0,0,0);d.setDate(d.getDate()-(6-i));return d;});
  const bars=week.map(d=>{const n=data.logs.filter(x=>new Date(x.date).toDateString()===d.toDateString()).length;const h=n?Math.max(12,Math.min(100,n*25)):5;return `<div class="bar-wrap"><div class="bar" style="height:${h}%" title="${n} mindful moments"></div><span class="bar-label">${d.toLocaleDateString(undefined,{weekday:'short'})}</span></div>`}).join('');
  const weekStart=week[0], weekLogs=data.logs.filter(x=>new Date(x.date)>=weekStart), paused=refocused(data.logs), streak=computeStreak();
  main.innerHTML=heading('A WIDER VIEW','Cognitive Journey','Notice your patterns without judgment.')+`<div class="stack">${card(`<div class="card-head"><div><p class="eyebrow">THIS WEEK</p><h2>Mindful moments</h2></div><span class="tag">${percentage(weekLogs)}% refocused</span></div><p class="insight-note">Your attention is a practice. Every pause is part of the path.</p><div class="chart">${bars}</div>`)}<div class="summary-grid">${card(`<strong>${refocused(weekLogs)}</strong><span>Return moments this week</span>`)}${card(`<strong>${paused}</strong><span>Mindful moments all time</span>`)}${card(`<strong>${streak}</strong><span>Day mindful streak</span>`)}</div>${card(`<h3>Gentle progress</h3><p class="subtitle">${paused?`You chose to pause ${paused} time${paused===1?'':'s'}. That awareness is progress.`:'Your journey will take shape as you record reflections and make mindful choices.'}</p>`)}</div>`;
}
function computeStreak(){let n=0,day=new Date();day.setHours(0,0,0,0);const has=d=>[...data.logs.map(x=>x.date),...data.entries.map(x=>x.date)].some(x=>new Date(x).toDateString()===d.toDateString());if(!has(day)){day.setDate(day.getDate()-1);if(!has(day))return 0}while(has(day)&&n<365){n++;day.setDate(day.getDate()-1)}return n}
function renderSettings(){
 const apps=data.apps.map((a,i)=>`<div class="app-row"><span class="app-glyph">◉</span><div class="setting-copy"><strong>${esc(a.name)}</strong><span>${a.enabled?'Preference on':'Preference off'}</span></div><label class="sr-only" for="enabled-${i}">Enable ${esc(a.name)}</label><input class="switch" type="checkbox" id="enabled-${i}" data-enabled="${i}" ${a.enabled?'checked':''}><label class="sr-only" for="opens-${i}">Daily free opens</label><input type="number" id="opens-${i}" data-opens="${i}" min="0" max="30" value="${a.opens}" title="Free opens per day"><label class="sr-only" for="cooldown-${i}">Cooldown minutes</label><input type="number" id="cooldown-${i}" data-cooldown="${i}" min="5" max="180" step="5" value="${a.cooldown}" title="Cooldown minutes"></div>`).join('');
 main.innerHTML=heading('YOUR BOUNDARIES, YOURS TO CHOOSE','Rules & settings','Shape a pause that supports the life you want.')+`<div class="stack">${card(`<div class="card-head"><h2>App limit preferences</h2><button class="small-button" id="add-app">＋ Add app</button></div><p class="subtitle" style="margin:0 0 12px">These values are saved in this browser only. A web page cannot detect or block other apps. Actual app check-ins are available in the native iPhone app through Shortcuts.</p>${apps||'<p class="subtitle">No apps added yet.</p>'}`)}${card(`<h2>Privacy by design</h2><p class="subtitle">Your goals, journal, and app rules are saved in this browser only. This web preview does not connect to a server or track you.</p><button class="text-button" id="export-data">Download my data</button> <button class="text-button" id="reset-data">Reset preview data</button>`)}${card(`<h2>About Cognitive Liberty</h2><p class="subtitle">Your attention. Your future. Your choice.<br><br>This browser preview mirrors the personal reflection tools in the native iPhone app. iOS Shortcuts interception and opening other apps are available only in the native version. For local Xcode installs, Developer Mode is required on iOS 16 and later. A free Personal Team provisioning profile expires after 7 days; rebuild and reinstall from Xcode when it expires.</p>`)}</div>`;
 main.querySelectorAll('[data-enabled]').forEach(el=>el.onchange=()=>{data.apps[+el.dataset.enabled].enabled=el.checked;save();render();});
 main.querySelectorAll('[data-opens]').forEach(el=>el.onchange=()=>{data.apps[+el.dataset.opens].opens=Math.max(0,Math.min(30,+el.value||0));save();toast('Free opens updated.');});
 main.querySelectorAll('[data-cooldown]').forEach(el=>el.onchange=()=>{data.apps[+el.dataset.cooldown].cooldown=Math.max(5,Math.min(180,+el.value||30));save();toast('Cooldown updated.');});
 document.querySelector('#add-app').onclick=appDialog;
 document.querySelector('#export-data').onclick=()=>{const blob=new Blob([JSON.stringify(data,null,2)],{type:'application/json'}),a=document.createElement('a');a.href=URL.createObjectURL(blob);a.download='cognitive-liberty-data.json';a.click();URL.revokeObjectURL(a.href);};
 document.querySelector('#reset-data').onclick=()=>confirm('Reset this browser preview and erase its saved goals, reflections, and settings?')&&(localStorage.removeItem(STORAGE_KEY),data=structuredClone(starter),save(),render());
}
function showModal(title,sub,fields,onSubmit){modal.innerHTML=`<form method="dialog" class="modal-inner" id="modal-form"><h2 class="modal-title">${title}</h2><p class="modal-sub">${sub}</p>${fields}<div class="modal-actions"><button class="small-button" value="cancel" formnovalidate>Cancel</button><button class="primary-button" id="save-modal" value="default">Save</button></div></form>`;modal.showModal();document.querySelector('#modal-form').addEventListener('submit',e=>{if(e.submitter?.value==='cancel')return;e.preventDefault();onSubmit(new FormData(e.currentTarget));});}
function goalDialog(){showModal('Add a goal','Choose one meaningful step for your future self.',`<div class="field"><label for="goal-title">Goal</label><input id="goal-title" name="title" maxlength="90" placeholder="e.g. Read for 20 minutes" required></div><div class="field"><label for="goal-category">Area</label><select id="goal-category" name="category">${['Health','Career','Learning','Creativity','Relationships','Fitness','Mindfulness','Personal Growth','General'].map(x=>`<option>${x}</option>`).join('')}</select></div><div class="field"><label><input type="checkbox" name="primary"> Make this my primary focus</label></div>`,f=>{if(f.get('primary'))data.goals.forEach(g=>g.primary=false);data.goals.unshift({id:crypto.randomUUID(),title:f.get('title').trim(),category:f.get('category'),primary:!!f.get('primary'),done:false});save();modal.close();render();});}
function futureDialog(){showModal('Future self','Write a reminder of who you are becoming.',`<div class="field"><label for="future">Your statement</label><textarea id="future" name="future" maxlength="280" placeholder="I am becoming someone who…">${esc(data.futureSelf)}</textarea></div>`,f=>{data.futureSelf=f.get('future').trim();save();modal.close();render();});}
let selectedMood='😊', selectedStars=3;
function entryDialog(){selectedMood='😊';selectedStars=3;showModal('A moment to reflect','What pulled at your attention today?',`<div class="field"><label>How are you feeling?</label><div class="mood-picker">${['🌟','😊','🌿','🥱','🌪️'].map((m,i)=>`<button type="button" class="mood-option ${m==='😊'?'selected':''}" data-mood="${m}" aria-label="Mood ${i+1}">${m}</button>`).join('')}</div></div><div class="field"><label>How aligned did today feel?</label><div class="stars">${[1,2,3,4,5].map(n=>`<button type="button" class="star ${n<=3?'selected':''}" data-star="${n}" aria-label="${n} stars">★</button>`).join('')}</div></div><div class="field"><label for="entry-note">A few words</label><textarea id="entry-note" name="note" maxlength="1200" placeholder="I noticed…"></textarea></div>`,f=>{data.entries.push({id:crypto.randomUUID(),mood:selectedMood,alignment:selectedStars,note:f.get('note').trim(),date:new Date().toISOString()});save();modal.close();render();toast('Reflection saved on this device.');});modal.querySelectorAll('[data-mood]').forEach(b=>b.onclick=()=>{selectedMood=b.dataset.mood;modal.querySelectorAll('[data-mood]').forEach(x=>x.classList.toggle('selected',x===b));});modal.querySelectorAll('[data-star]').forEach(b=>b.onclick=()=>{selectedStars=+b.dataset.star;modal.querySelectorAll('[data-star]').forEach(x=>x.classList.toggle('selected',+x.dataset.star<=selectedStars));});}
function appDialog(){showModal('Add an app','Set a gentle daily boundary.',`<div class="field"><label for="app-name">App name</label><input id="app-name" name="name" maxlength="36" placeholder="e.g. X" required></div><div class="field"><label for="app-opens">Free opens each day</label><input id="app-opens" type="number" name="opens" min="0" max="30" value="3"></div><div class="field"><label for="app-cooldown">Cooldown (minutes)</label><input id="app-cooldown" type="number" name="cooldown" min="5" max="180" step="5" value="30"></div>`,f=>{data.apps.push({name:f.get('name').trim(),opens:+f.get('opens'),cooldown:+f.get('cooldown'),enabled:true});save();modal.close();render();});}
function breathingDialog(){showModal('Quick stillness','A gentle box breathing cycle. Follow the orb: inhale, hold, exhale, hold.',`<div class="breath-orb">Breathe</div><p class="subtitle" style="text-align:center">Inhale · hold · exhale · hold</p>`,()=>modal.close());}
function toast(message){const el=document.querySelector('#toast');el.textContent=message;el.classList.add('show');clearTimeout(toast.timer);toast.timer=setTimeout(()=>el.classList.remove('show'),1900)}
document.querySelectorAll('.tab,[data-tab]').forEach(b=>b.addEventListener('click',()=>{if(b.dataset.tab){currentTab=b.dataset.tab;render();window.scrollTo({top:0,behavior:'smooth'});}}));
render();
