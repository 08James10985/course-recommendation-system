(() => {
  const raw = sessionStorage.getItem('courseCompassResults');
  if (!raw) { document.querySelector('#resultsList').innerHTML = '<div class="empty-state"><h2>No assessment results yet</h2><p>Complete the short assessment to see your course recommendations.</p><a class="button button-primary" href="/assessment">Start assessment</a></div>'; return; }
  const data = JSON.parse(raw), student = data.student;
  document.querySelector('#resultTitle').textContent = `${student.name === 'Student' ? 'Your' : `${student.name}’s`} strongest matches.`;
  document.querySelector('#resultSubtitle').textContent = `Here are your highest-scoring programs based on your ${student.strand.toUpperCase()} profile and the grades you entered.`;
  document.querySelector('#profileStrip').innerHTML = `<span><i data-lucide="graduation-cap"></i> Grade ${student.grade_level}</span><span><i data-lucide="book-open"></i> ${student.strand.toUpperCase()} strand${student.specialization ? ` · ${student.specialization.replaceAll('_',' ')}` : ''}</span><span><i data-lucide="notebook-tabs"></i> ${Object.keys(student.grades).length} grades considered</span>`;
  const list = document.querySelector('#resultsList');
  const allRecommendations = data.all_recommendations || data.recommendations;
  const showAllButton = document.querySelector('#showAllBtn');
  let expanded = false;
  function renderRecommendations(recommendations) {
  list.innerHTML = recommendations.map((r, i) => {
    const breakdown = r.subject_breakdown.map(s => `<div class="contribution-row"><span>${s.name}</span><span>${s.grade} × ${(s.weight*100).toFixed(0)}%</span><b>${Number(s.contribution).toFixed(1)}</b></div>`).join('');
    const strengths = r.strengths.length ? r.strengths.map(s=>`<span class="strength-chip">${s}</span>`).join('') : '<span class="muted">No entered relevant subject grade was 85 or higher.</span>';
    return `<article class="recommendation-card ${i===0?'top-pick':''}"><div class="rec-rank">${String(r.rank).padStart(2,'0')}</div><div class="rec-main"><div class="rec-category">${r.category.replaceAll('_',' ')}${i===0?'<span class="top-label">TOP MATCH</span>':''}</div><h2>${r.name}</h2><div class="rec-meta"><span>${r.abbreviation}</span><span class="align-badge align-${r.alignment_class}">${r.alignment}</span><span class="evidence-label">${r.evidence_level==='limited'?'Limited evidence':'Good evidence'}</span></div><p class="rec-description">${r.description}</p><div class="score-track"><span style="width:${Math.max(0,Math.min(100,r.score))}%"></span></div><div class="score-label"><span>Suitability score</span><b>${Number(r.score).toFixed(1)}<small> / 100</small></b></div><div class="strengths-row"><b>Subject strengths</b><div>${strengths}</div></div><details class="rec-details"><summary><i data-lucide="scan-search"></i> How was this recommendation calculated?</summary><div class="details-content"><p>${r.explanation}</p><div class="formula-box"><span>Academic fit (90%)</span><b>${Number(r.academic_score).toFixed(1)}</b><span>Strand alignment (10%)</span><b>${r.alignment_score}</b><span>Final suitability</span><b>${Number(r.score).toFixed(1)}</b></div><h3>Subject contributions</h3><div class="contribution-list">${breakdown}</div><h3>Prolog facts used</h3><pre class="prolog-evidence">${r.prolog_evidence.join('\n')}</pre><small>Weights are normalized over relevant grades supplied. Missing subjects were excluded rather than scored as zero.</small></div></details><details class="rec-details"><summary><i data-lucide="book-open-text"></i> View course details</summary><div class="details-content"><h3>Possible careers</h3><div class="career-chips">${r.careers.map(c=>`<span>${c}</span>`).join('')}</div><h3>Preparation note</h3><p>${r.preparation_needs}</p></div></details></div><div class="rec-score"><b>${Number(r.score).toFixed(1)}</b><small>score</small></div></article>`;
  }).join('');
  }
  function updateView() {
    expanded = !expanded;
    renderRecommendations(expanded ? allRecommendations : allRecommendations.slice(0, 5));
    showAllButton.innerHTML = expanded ? 'Show top five <i data-lucide="chevrons-up"></i>' : 'View all recommendations <i data-lucide="chevrons-down"></i>';
    if (window.lucide) lucide.createIcons();
  }
  showAllButton.classList.toggle('hidden', allRecommendations.length <= 5);
  showAllButton.addEventListener('click', updateView);
  renderRecommendations(allRecommendations.slice(0, 5));
  if (window.lucide) lucide.createIcons();
})();
