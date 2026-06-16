// API Configuration - change this URL when deploying the backend
// In development: leave as empty string (uses Vite proxy)
// In production: set to your deployed backend URL (e.g., https://your-app.onrender.com)
const API_BASE_URL = import.meta.env.VITE_API_URL || '';

export const API = {
  // Sessions
  getSessions: () => fetch(`${API_BASE_URL}/api/sessions`).then(r => r.json()),
  getSession: (id) => fetch(`${API_BASE_URL}/api/sessions/${id}`).then(r => r.json()),
  createSession: (data) => fetch(`${API_BASE_URL}/api/sessions`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),
  updateSession: (id, data) => fetch(`${API_BASE_URL}/api/sessions/${id}`, {
    method: 'PUT', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),
  deleteSession: (id) => fetch(`${API_BASE_URL}/api/sessions/${id}`, { method: 'DELETE' }),

  // Items
  createItem: (sessionId, data) => fetch(`${API_BASE_URL}/api/sessions/${sessionId}/items`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),
  updateItem: (id, data) => fetch(`${API_BASE_URL}/api/items/${id}`, {
    method: 'PUT', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),
  deleteItem: (id) => fetch(`${API_BASE_URL}/api/items/${id}`, { method: 'DELETE' }),

  // Product Options
  createOption: (itemId, data) => fetch(`${API_BASE_URL}/api/items/${itemId}/options`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),
  deleteOption: (id) => fetch(`${API_BASE_URL}/api/options/${id}`, { method: 'DELETE' }),

  // Combo Optimizer
  optimizeCombo: (data) => fetch(`${API_BASE_URL}/api/combos/optimize`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),

  // Analytics
  getDashboardStats: () => fetch(`${API_BASE_URL}/api/analytics/dashboard`).then(r => r.json()),

  // AI Chat
  aiChat: (data) => fetch(`${API_BASE_URL}/api/ai/chat`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data)
  }).then(r => r.json()),
};
