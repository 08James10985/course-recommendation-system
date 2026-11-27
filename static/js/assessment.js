(() => {
  const form = document.querySelector('#assessmentForm');
  if (!form) return;
  const steps = [...document.querySelectorAll('.form-step')];
  const titles = ['Your information', 'Your SHS strand', 'Subject grades', 'Review and submit'];
  let current = 0;
  let selectedStrand = '';
  let subjectData = [];
  const byId = id => document.getElementById(id);

  async function api(url, options) {
    const response = await fetch(url, options);
    const data = await response.json();
    if (!response.ok) throw new Error(data.error || 'Something went wrong. Please try again.');
    return data;
  }

  function renderStrands(strands) {
    const icons = {stem:'atom', abm:'briefcase-business', humss:'users-round', gas:'library-big', tvl:'wrench'};
    byId('strandGrid').innerHTML = strands.map(s => `<button type="button" class="strand-card" data-strand="${s.id}" aria-pressed="false"><span class="strand-icon"><i data-lucide="${icons[s.id] || 'book-open'}"></i></span><b>${s.code}</b><small>${s.name}</small><span class="radio-mark"></span></button>`).join('');
    byId('strandGrid').querySelectorAll('.strand-card').forEach(card => card.addEventListener('click', async () => {
      byId('strandGrid').querySelectorAll('.strand-card').forEach(c => { c.classList.remove('selected'); c.setAttribute('aria-pressed', 'false'); });
      card.classList.add('selected'); selectedStrand = card.dataset.strand;
      card.setAttribute('aria-pressed', 'true'); clearError();
      byId('specializationWrap').classList.toggle('hidden', selectedStrand !== 'tvl');
      byId('subjectGrid').innerHTML = '<p class="loading-note">Loading your subjects…</p>';
      try { subjectData = (await api(`/api/subjects?strand=${selectedStrand}`)).subjects.filter(s => s.id !== 'ict_specialization'); renderSubjects(subjectData); }
      catch (e) { showError(e.message); }
    }));
    if (window.lucide) lucide.createIcons();
  }

  function renderSubjects(subjects) {
    byId('subjectGrid').innerHTML = subjects.map(s => `<label class="grade-field"><span>${s.name}</span><input type="number" min="0" max="100" step="0.01" inputmode="decimal" data-subject="${s.id}" placeholder="Grade / 100"><small>Optional if not taken</small></label>`).join('');
  }

  function showError(message) { const el = byId('globalError'); el.textContent = message; el.classList.remove('hidden'); }
  function clearError() { byId('globalError').textContent = ''; byId('globalError').classList.add('hidden'); }

  function validateStep() {
    clearError();
    if (current === 0 && !byId('gradeLevel').value) { showError('Select your current grade level to continue.'); return false; }
    if (current === 1 && !selectedStrand) { showError('Choose your SHS strand to continue.'); return false; }
    if (current === 2) {
      const inputs = [...byId('subjectGrid').querySelectorAll('input')];
      const entered = inputs.filter(i => i.value.trim() !== '');
      if (!entered.length) { showError('Enter at least one subject grade.'); return false; }
      for (const input of entered) if (Number(input.value) < 0 || Number(input.value) > 100) { showError('Grades must be between 0 and 100.'); return false; }
    }
    return true;
  }

  function renderReview() {
    const strand = document.querySelector('.strand-card.selected')?.querySelector('b')?.textContent || '';
    const grades = [...byId('subjectGrid').querySelectorAll('input')].filter(i => i.value !== '').map(i => {
      const label = i.closest('label').querySelector('span').textContent;
      return `<li><span>${label}</span><b>${Number(i.value)}</b></li>`;
    }).join('');
    byId('reviewBox').innerHTML = `<div class="review-row"><span>Student</span><b>${escapeHtml(byId('studentName').value.trim() || 'Student')}</b></div><div class="review-row"><span>Grade level</span><b>Grade ${byId('gradeLevel').value}</b></div><div class="review-row"><span>SHS strand</span><b>${strand}${selectedStrand === 'tvl' && byId('specialization').value ? ` · ${byId('specialization').selectedOptions[0].text}` : ''}</b></div><div class="review-grades"><b>${[...byId('subjectGrid').querySelectorAll('input')].filter(i=>i.value!=='').length} grades entered</b><ul>${grades}</ul></div>`;
  }
  function escapeHtml(s) { return s.replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c])); }
  function showStep() {
    steps.forEach((step, i) => step.classList.toggle('active', i === current));
    byId('stepLabel').textContent = `Step ${current + 1} of 4`;
    byId('stepTitle').textContent = titles[current];
    byId('progressFill').style.width = `${((current + 1) / 4) * 100}%`;
    document.querySelector('.progress-track').setAttribute('aria-valuenow', String(current + 1));
    byId('prevBtn').classList.toggle('hidden', current === 0);
    byId('nextBtn').classList.toggle('hidden', current === 3);
    byId('submitBtn').classList.toggle('hidden', current !== 3);
    if (current === 3) renderReview();
    if (window.lucide) lucide.createIcons();
    const heading = steps[current].querySelector('h2');
    if (heading) { heading.tabIndex = -1; heading.focus({preventScroll:true}); }
  }
  byId('nextBtn').addEventListener('click', () => { if (validateStep()) { current++; showStep(); } });
  byId('prevBtn').addEventListener('click', () => { current = Math.max(0, current - 1); clearError(); showStep(); });
  form.addEventListener('submit', async event => {
    event.preventDefault(); clearError();
    const grades = {};
    byId('subjectGrid').querySelectorAll('input').forEach(i => { if (i.value !== '') grades[i.dataset.subject] = Number(i.value); });
    const submit = byId('submitBtn'); submit.disabled = true; submit.innerHTML = '<span class="spinner"></span> Prolog is evaluating…';
    try {
      const result = await api('/api/recommend', {method:'POST', headers:{'Content-Type':'application/json'}, body:JSON.stringify({name:byId('studentName').value, grade_level:byId('gradeLevel').value, strand:selectedStrand, specialization:byId('specialization').value, grades})});
      sessionStorage.setItem('courseCompassResults', JSON.stringify(result)); window.location.assign('/results');
    } catch (e) { showError(e.message); submit.disabled = false; submit.innerHTML = 'Find my matches <i data-lucide="sparkles"></i>'; if (window.lucide) lucide.createIcons(); }
  });
  api('/api/strands').then(data => renderStrands(data.strands)).catch(e => showError(e.message));
  showStep();
})();
