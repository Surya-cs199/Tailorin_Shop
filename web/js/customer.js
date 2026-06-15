/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
/* ============================================================
   THREADCRAFT - customer.js
   Order tracking, progress display, WhatsApp notifications
   ============================================================ */

const STATUS_STEPS = [
  { key:'Order Received',        icon:'📥', label:'Received' },
  { key:'Cutting Started',       icon:'✂️', label:'Cutting' },
  { key:'Stitching in Progress', icon:'🪡', label:'Stitching' },
  { key:'Quality Check',         icon:'🔍', label:'QC' },
  { key:'Ready for Pickup',      icon:'✅', label:'Ready' },
  { key:'Delivered',             icon:'🚀', label:'Delivered' },
];

function getStatusIndex(status) {
  return STATUS_STEPS.findIndex(s => s.key === status);
}

function searchOrders() {
  const input = document.getElementById('searchMobile').value.trim().replace(/\s+/g,'');
  if (!input || input.length < 10) {
    showToast('Invalid Number', 'Please enter a valid 10-digit mobile number', 'error');
    return;
  }
  // Normalize
  const mobile = input.startsWith('+91') ? input : (input.startsWith('91') ? '+' + input : '+91' + input.replace(/^\+91/,''));

  const orders = JSON.parse(localStorage.getItem('tc_orders') || '[]');
  const matched = orders.filter(o => o.mobile.replace(/\s/g,'') === mobile.replace(/\s/g,''));

  const container = document.getElementById('ordersContainer');
  const emptyState = document.getElementById('emptyState');

  if (matched.length === 0) {
    container.innerHTML = `
      <div class="empty-state">
        <span class="empty-icon">🔍</span>
        <h5>No Orders Found</h5>
        <p>We couldn't find any orders for <strong>${mobile}</strong></p>
        <a href="designer-blouse.html" class="btn btn-primary-custom mt-3">Place Your First Order</a>
      </div>
    `;
    showToast('Not Found', 'No orders found for this number', 'info');
    return;
  }

  container.innerHTML = `
    <div style="margin-bottom:16px;color:rgba(255,255,255,0.55);font-size:0.9rem">
      Found <strong style="color:var(--pink)">${matched.length}</strong> order(s) for ${mobile}
    </div>
    ${matched.map(renderOrderCard).join('')}
  `;

  showToast('Orders Found', `${matched.length} order(s) found for ${mobile}`, 'success');
}

function renderOrderCard(order) {
  const stepIdx = getStatusIndex(order.status);
  const progress = Math.round(((stepIdx + 1) / STATUS_STEPS.length) * 100);

  const stepsHTML = STATUS_STEPS.map((s, i) => {
    const cls = i < stepIdx ? 'done' : i === stepIdx ? 'active' : 'pending';
    const labelCls = i === stepIdx ? 'active-label' : '';
    return `
      <div class="progress-step">
        <div class="progress-step-dot ${cls}">${s.icon}</div>
        <div class="progress-step-label ${labelCls}">${s.label}</div>
      </div>
    `;
  }).join('');

  const historyHTML = (order.statusHistory || [{ status: order.status, time: order.date }])
    .map(h => `
      <div style="display:flex;align-items:flex-start;gap:10px;margin-bottom:10px">
        <div style="width:8px;height:8px;border-radius:50%;background:var(--pink);margin-top:6px;flex-shrink:0"></div>
        <div>
          <div style="font-weight:600;font-size:0.85rem">${h.status}</div>
          <div style="color:rgba(255,255,255,0.4);font-size:0.75rem">${h.time}</div>
        </div>
      </div>
    `).join('');

  return `
    <div class="order-card">
      <div class="order-header">
        <div>
          <div class="order-id">${order.id}</div>
          <div class="order-meta">
            <i class="fas fa-calendar me-1"></i>${order.date} &nbsp;·&nbsp;
            <i class="fas fa-user me-1"></i>${order.name}
          </div>
        </div>
        <div style="display:flex;gap:10px;align-items:center;flex-wrap:wrap">
          <span class="status-badge status-${order.status.toLowerCase().replace(/\s+/g,'-').replace(/[^a-z-]/g,'')}">${order.status}</span>
          <span style="font-weight:700;color:var(--amber)">₹${order.price || '–'}</span>
        </div>
      </div>

      <div class="order-design-chip">
        <div class="design-chip-icon">👗</div>
        <div class="design-chip-info">
          <strong>${order.design}</strong>
          <small>${order.fabric}</small>
        </div>
        <div style="margin-left:auto">
          <span class="blouse-tag">${order.designId || ''}</span>
        </div>
      </div>

      <!-- Progress Bar -->
      <div class="progress-bar-wrap">
        <div class="progress-bar-fill" style="width:${progress}%"></div>
      </div>
      <div style="display:flex;justify-content:space-between;color:rgba(255,255,255,0.4);font-size:0.75rem;margin-bottom:12px">
        <span>Progress</span><span>${progress}%</span>
      </div>

      <!-- Step Icons -->
      <div class="progress-steps mb-3">${stepsHTML}</div>

      <!-- Measurements -->
      <div class="mb-3" id="measure-${order.id}" style="display:none">
        <h6 style="color:rgba(255,255,255,0.6);font-size:0.8rem;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:12px">Your Measurements</h6>
        <table class="measurements-table w-100">
          <tr><td>Bust</td><td>${order.bust || '–'}"</td></tr>
          <tr><td>Waist</td><td>${order.waist || '–'}"</td></tr>
          <tr><td>Shoulder</td><td>${order.shoulder || '–'}"</td></tr>
          <tr><td>Sleeve Length</td><td>${order.sleeve || '–'}"</td></tr>
          <tr><td>Front Length</td><td>${order.frontLen || '–'}"</td></tr>
          <tr><td>Back Length</td><td>${order.backLen || '–'}"</td></tr>
        </table>
      </div>

      <!-- History -->
      <div class="mb-3" id="history-${order.id}" style="display:none">
        <h6 style="color:rgba(255,255,255,0.6);font-size:0.8rem;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:12px">Status History</h6>
        ${historyHTML}
      </div>

      <!-- Actions -->
      <div style="display:flex;gap:10px;flex-wrap:wrap;margin-top:16px">
        <button onclick="toggleSection('measure-${order.id}')" class="btn btn-outline-custom btn-sm">
          <i class="fas fa-ruler me-1"></i>Measurements
        </button>
        <button onclick="toggleSection('history-${order.id}')" class="btn btn-outline-custom btn-sm">
          <i class="fas fa-history me-1"></i>History
        </button>
        <button onclick="requestWAUpdate('${order.mobile}','${order.id}')" class="wa-notify-btn">
          <i class="fab fa-whatsapp"></i>Get Update on WhatsApp
        </button>
        <a href="payment.html" class="btn btn-primary-custom btn-sm">
          <i class="fas fa-qrcode me-1"></i>Pay
        </a>
      </div>
    </div>
  `;
}

function toggleSection(id) {
  const el = document.getElementById(id);
  if (el) el.style.display = el.style.display === 'none' ? 'block' : 'none';
}

function requestWAUpdate(mobile, orderId) {
  const msg = encodeURIComponent(
`Hi ThreadCraft! 👋
Could you please send me an update on my order *${orderId}*?
Thank you!`
  );
  window.open(`https://wa.me/919876543210?text=${msg}`, '_blank');
  showToast('WhatsApp Opened', 'Sending status request to ThreadCraft', 'whatsapp');
}

// Allow pressing Enter to search
document.getElementById('searchMobile').addEventListener('keydown', e => {
  if (e.key === 'Enter') searchOrders();
});

// Demo: Add sample orders if localStorage is empty
if (!localStorage.getItem('tc_orders')) {
  const demo = [
    {
      id: 'TC-240501', name: 'Demo Customer', mobile: '+919876543210',
      design: 'Peacock Embroidery', designId: 'B001', fabric: 'Silk', price: 1200,
      bust: '36', waist: '30', shoulder: '14', sleeve: '22', frontLen: '15', backLen: '14',
      notes: 'Prefer dark green thread for peacock',
      status: 'Stitching in Progress', date: '01/06/2025',
      statusHistory: [
        { status: 'Order Received',  time: '01/06/2025, 10:00 AM' },
        { status: 'Cutting Started', time: '02/06/2025, 11:30 AM' },
        { status: 'Stitching in Progress', time: '03/06/2025, 09:00 AM' },
      ]
    }
  ];
  localStorage.setItem('tc_orders', JSON.stringify(demo));
}
