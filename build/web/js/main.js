/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
/* ============================================================
   THREADCRAFT - main.js
   Shared utilities: navbar, stats counter, toast, scroll
   ============================================================ */

// ---- Navbar scroll effect ----
window.addEventListener('scroll', () => {
  const nav = document.getElementById('mainNav');
  if (nav) {
    nav.classList.toggle('scrolled', window.scrollY > 60);
  }
});

// ---- Animate counters ----
function animateCounters() {
  document.querySelectorAll('.stat-number').forEach(el => {
    const target = parseInt(el.getAttribute('data-target'));
    if (!target) return;
    let current = 0;
    const step = Math.ceil(target / 60);
    const timer = setInterval(() => {
      current = Math.min(current + step, target);
      el.textContent = current.toLocaleString();
      if (current >= target) clearInterval(timer);
    }, 20);
  });
}

// ---- IntersectionObserver for scroll animations ----
const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
      if (entry.target.querySelector('.stat-number')) animateCounters();
    }
  });
}, { threshold: 0.15 });

document.querySelectorAll('.service-card,.testimonial-card,.step-item,.agent-stat-card').forEach(el => {
  observer.observe(el);
});

// Auto start hero counters
setTimeout(animateCounters, 1000);

// ---- Toast Notifications ----
function showToast(title, message, type = 'success') {
  const container = document.getElementById('toastContainer');
  if (!container) return;
  const icons = { success: '✅', error: '❌', info: 'ℹ️', warning: '⚠️', whatsapp: '📲' };
  const colors = {
    success:  { border: '#10B981', color: '#10B981' },
    error:    { border: '#EF4444', color: '#EF4444' },
    info:     { border: '#06B6D4', color: '#06B6D4' },
    warning:  { border: '#F59E0B', color: '#F59E0B' },
    whatsapp: { border: '#25D366', color: '#25D366' }
  };
  const c = colors[type] || colors.success;
  const toast = document.createElement('div');
  toast.className = 'custom-toast';
  toast.style.borderColor = c.border;
  toast.innerHTML = `
    <div class="toast-icon">${icons[type] || '✅'}</div>
    <div class="toast-text">
      <strong style="color:${c.color}">${title}</strong>
      <span>${message}</span>
    </div>
    <button onclick="this.parentElement.remove()" style="background:none;border:none;color:rgba(255,255,255,0.4);cursor:pointer;font-size:1.1rem;margin-left:auto">✕</button>
  `;
  container.appendChild(toast);
  setTimeout(() => {
    toast.style.animation = 'toastSlide 0.3s ease reverse';
    setTimeout(() => toast.remove(), 300);
  }, 4000);
}

// ---- Smooth slide page transitions ----
document.querySelectorAll('a[href]').forEach(link => {
  const href = link.getAttribute('href');
  if (href && href.endsWith('.html') && !href.startsWith('http') && !href.startsWith('#')) {
    link.addEventListener('click', e => {
      e.preventDefault();
      document.body.style.opacity = '0';
      document.body.style.transform = 'translateY(-10px)';
      document.body.style.transition = 'all 0.3s ease';
      setTimeout(() => { window.location.href = href; }, 300);
    });
  }
});

// Page entry animation
window.addEventListener('load', () => {
  document.body.style.opacity = '0';
  document.body.style.transform = 'translateY(10px)';
  document.body.style.transition = 'all 0.5s ease';
  setTimeout(() => {
    document.body.style.opacity = '1';
    document.body.style.transform = 'translateY(0)';
  }, 50);
});

