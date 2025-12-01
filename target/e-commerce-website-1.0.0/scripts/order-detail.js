/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
/*
 * Order progress highlight script
 */

function changeStatus() {
  const root = document.getElementById('orderProgress');
  if (!root) return;

  // Normalize status: trim whitespace and convert to lowercase
  const rawStatus = root.getAttribute('data-status') || '';
  const status = rawStatus.trim().toLowerCase();
  
  // Debug log
  console.log('Order status from DB:', rawStatus);
  console.log('Normalized status:', status);
  
  const cards = Array.from(root.querySelectorAll('.op-card'));

  // Thứ tự card trong HTML (0-based index):
  // 0: Pending, 1: Waiting, 2: Confirming, 3: Shipping,
  // 4: Completed, 5: Cancelled, 6: Failed
  const statusToIndex = {
    'pending': 0,
    'waiting': 1,
    'confirming': 2,
    'shipping': 3,
    'completed': 4,
    'cancelled': 5,
    'failed': 6
  };

  const currentIndex = statusToIndex[status];
  
  // Debug log
  if (currentIndex === undefined) {
    console.warn('Unknown status:', status, '- defaulting to Pending');
  }

  // Reset all cards first
  cards.forEach(c => {
    c.classList.remove('is-done', 'is-active', 'is-idle', 'is-cancelled', 'is-failed');
  });

  // ===== CASE: Cancelled =====
  if (status === 'cancelled') {
    cards.forEach((c, i) => {
      if (i === 5) { // Cancelled card
        c.classList.add('is-cancelled', 'is-active');
      } else {
        c.classList.add('is-idle');
      }
    });
    return;
  }

  // ===== CASE: Failed (VNPay error) =====
  if (status === 'failed') {
    cards.forEach((c, i) => {
      if (i === 6) { // Failed card
        c.classList.add('is-failed', 'is-active');
      } else {
        c.classList.add('is-idle');
      }
    });
    return;
  }

  // ===== CASE: Completed =====
  if (status === 'completed') {
    cards.forEach((c, i) => {
      if (i <= 4) { // Pending through Completed
        c.classList.add('is-done');
      } else {
        c.classList.add('is-idle');
      }
    });
    return;
  }

  // ===== CASE: Normal flow: pending, waiting, confirming, shipping =====
  if (currentIndex !== undefined) {
    cards.forEach((c, i) => {
      if (i < currentIndex) {
        // Các bước trước đó đã hoàn thành
        c.classList.add('is-done');
      } else if (i === currentIndex) {
        // Bước hiện tại
        c.classList.add('is-active');
      } else {
        // Các bước phía sau
        c.classList.add('is-idle');
      }
    });
  } else {
    // Unknown status - default to pending
    cards.forEach((c, i) => {
      if (i === 0) {
        c.classList.add('is-active');
      } else {
        c.classList.add('is-idle');
      }
    });
  }
};

changeStatus();
