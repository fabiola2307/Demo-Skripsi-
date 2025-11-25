/**
 * Complete UI Screenshot Automation Script
 * Captures EVERY UI element, modal, form, and interaction
 * 
 * Requirements:
 * - Node.js installed
 * - Run: npm install playwright
 * - Server running on http://localhost:5173
 * 
 * Usage:
 * node screenshot-automation.js
 */

const { chromium } = require('playwright');
const path = require('path');
const fs = require('fs');

// Configuration
const BASE_URL = 'http://localhost:5173';
const SCREENSHOT_DIR = 'screenshots-complete';
const WAIT_TIME = 1000; // ms to wait for animations

// User credentials
const USERS = {
  admin: {
    email: 'admin@sdn-tumaluntung.sch.id',
    password: 'admin123',
    role: 'admin'
  },
  kepsek: {
    email: 'gerry@sdn-tumaluntung.sch.id',
    password: 'kepsek123',
    role: 'kepala-sekolah'
  },
  walikelas: {
    email: 'walikelas@sdn-tumaluntung.sch.id',
    password: 'wali123',
    role: 'wali-kelas'
  },
  guru: {
    email: 'wini@sdn-tumaluntung.sch.id',
    password: 'guru123',
    role: 'guru-mapel'
  }
};

// Utility functions
async function wait(ms) {
  return new Promise(resolve => setTimeout(resolve, ms));
}

async function ensureDir(dir) {
  if (!fs.existsSync(dir)) {
    fs.mkdirSync(dir, { recursive: true });
  }
}

async function takeScreenshot(page, name, folder = '') {
  const fullPath = path.join(SCREENSHOT_DIR, folder);
  await ensureDir(fullPath);
  const filepath = path.join(fullPath, `${name}.png`);
  await page.screenshot({ path: filepath, fullPage: true });
  console.log(`✓ Captured: ${filepath}`);
}

// Login function
async function login(page, email, password) {
  await page.goto(BASE_URL);
  await wait(WAIT_TIME);
  
  await page.fill('input[placeholder*="email"]', email);
  await wait(500);
  await page.fill('input[type="password"]', password);
  await wait(500);
  await page.click('button:has-text("Masuk")');
  await wait(WAIT_TIME * 2);
}

// Logout function
async function logout(page) {
  await page.click('button:has-text("Log Out")');
  await wait(WAIT_TIME);
}

// Screenshot capture functions

async function captureLoginPage(page) {
  console.log('\n📸 Capturing Login Page...');
  await page.goto(BASE_URL);
  await wait(WAIT_TIME);
  
  // Default state
  await takeScreenshot(page, '00-login-page-default');
  
  // With email filled
  await page.fill('input[placeholder*="email"]', 'admin@sdn-tumaluntung.sch.id');
  await takeScreenshot(page, '00-login-page-email-filled');
  
  // With both filled
  await page.fill('input[type="password"]', 'admin123');
  await takeScreenshot(page, '00-login-page-both-filled');
  
  // Clear for next test
  await page.reload();
}

async function captureAdminPages(page) {
  console.log('\n📸 Capturing Admin Pages...');
  await login(page, USERS.admin.email, USERS.admin.password);
  const folder = 'admin';
  
  // Dashboard
  await takeScreenshot(page, '01-dashboard-default', folder);
  
  // Students Management
  console.log('\n  📋 Students Management...');
  await page.click('a[href="/students"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '02-students-list-default', folder);
  
  // Search functionality
  await page.fill('input[placeholder*="Cari siswa"]', 'Fabiola');
  await wait(500);
  await takeScreenshot(page, '02-students-list-search-results', folder);
  await page.fill('input[placeholder*="Cari siswa"]', '');
  
  // Add Student Modal
  try {
    await page.click('button:has-text("Tambah Siswa")');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '02-students-add-modal-open', folder);
    
    // Fill form
    await page.fill('input[name="full_name"]', 'Test Student');
    await page.fill('input[name="nis"]', '123456789');
    await takeScreenshot(page, '02-students-add-modal-filled', folder);
    
    // Close modal (click outside or close button)
    await page.keyboard.press('Escape');
    await wait(500);
  } catch (e) {
    console.log('  ⚠️  Add modal not found or error:', e.message);
  }
  
  // Edit Student Modal
  try {
    await page.click('button:has-text("Edit"):first-of-type');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '02-students-edit-modal-open', folder);
    await page.keyboard.press('Escape');
    await wait(500);
  } catch (e) {
    console.log('  ⚠️  Edit modal not found or error:', e.message);
  }
  
  // Delete Confirmation
  try {
    await page.click('button:text("🗑️"):first-of-type');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '02-students-delete-modal', folder);
    await page.keyboard.press('Escape');
    await wait(500);
  } catch (e) {
    console.log('  ⚠️  Delete modal not found or error:', e.message);
  }
  
  // Student Detail Page
  try {
    await page.click('button:has-text("Detail"):first-of-type');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '02-students-detail-page', folder);
    await page.goBack();
    await wait(WAIT_TIME);
  } catch (e) {
    console.log('  ⚠️  Student detail not found or error:', e.message);
  }
  
  // Teachers Management
  console.log('\n  👨‍🏫 Teachers Management...');
  await page.click('a[href*="/users"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '03-teachers-list-default', folder);
  
  // Search teachers
  await page.fill('input[placeholder*="Cari guru"]', 'Wini');
  await wait(500);
  await takeScreenshot(page, '03-teachers-list-search', folder);
  await page.fill('input[placeholder*="Cari guru"]', '');
  
  // Add Teacher Modal
  try {
    await page.click('button:has-text("Tambah Guru")');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '03-teachers-add-modal-open', folder);
    await page.keyboard.press('Escape');
    await wait(500);
  } catch (e) {
    console.log('  ⚠️  Add teacher modal not found');
  }
  
  // Subjects Management
  console.log('\n  📚 Subjects Management...');
  await page.click('a[href*="/admin/subjects"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '04-subjects-list-default', folder);
  
  // Add Subject Modal
  try {
    await page.click('button:has-text("Tambah Mata Pelajaran")');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '04-subjects-add-modal-open', folder);
    await page.keyboard.press('Escape');
    await wait(500);
  } catch (e) {
    console.log('  ⚠️  Add subject modal not found');
  }
  
  // Teacher Assignments
  console.log('\n  📝 Teacher Assignments...');
  await page.click('a[href*="/admin/teacher-assignments"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '05-assignments-list-default', folder);
  
  // Add Assignment Modal
  try {
    await page.click('button:has-text("Tambah Penugasan")');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '05-assignments-add-modal-open', folder);
    await page.keyboard.press('Escape');
    await wait(500);
  } catch (e) {
    console.log('  ⚠️  Add assignment modal not found');
  }
  
  // Settings
  console.log('\n  ⚙️  Settings...');
  await page.click('a[href="/settings"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '06-settings-default', folder);
  
  await logout(page);
}

async function captureKepalaSekolahPages(page) {
  console.log('\n📸 Capturing Kepala Sekolah Pages...');
  await login(page, USERS.kepsek.email, USERS.kepsek.password);
  const folder = 'kepala-sekolah';
  
  // Dashboard
  await takeScreenshot(page, '01-dashboard-default', folder);
  
  // Students (Read-only)
  await page.click('a[href="/students"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '02-students-list-default', folder);
  
  // Search
  await page.fill('input[placeholder*="Cari siswa"]', 'Park');
  await wait(500);
  await takeScreenshot(page, '02-students-list-search', folder);
  await page.fill('input[placeholder*="Cari siswa"]', '');
  
  // Teachers
  await page.click('a[href*="/users"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '03-teachers-list-default', folder);
  
  // Raport
  await page.click('a[href="/reports"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '04-raport-list-default', folder);
  
  // Try to open raport detail
  try {
    await page.click('a:has-text("Lihat"):first-of-type');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '04-raport-detail-view', folder);
    await page.goBack();
    await wait(WAIT_TIME);
  } catch (e) {
    console.log('  ⚠️  Raport detail not accessible');
  }
  
  // Settings
  await page.click('a[href="/settings"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '06-settings-default', folder);
  
  await logout(page);
}

async function captureWaliKelasPages(page) {
  console.log('\n📸 Capturing Wali Kelas Pages...');
  await login(page, USERS.walikelas.email, USERS.walikelas.password);
  const folder = 'wali-kelas';
  
  // Dashboard
  await takeScreenshot(page, '01-dashboard-default', folder);
  
  // Raport
  try {
    await page.click('a[href="/reports"]');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '02-raport-list-default', folder);
  } catch (e) {
    console.log('  ⚠️  Raport page not found');
  }
  
  // Settings
  await page.click('a[href="/settings"]');
  await wait(WAIT_TIME);
  await takeScreenshot(page, '03-settings-default', folder);
  
  await logout(page);
}

async function captureGuruMapelPages(page) {
  console.log('\n📸 Capturing Guru Mapel Pages...');
  
  try {
    await login(page, USERS.guru.email, USERS.guru.password);
    const folder = 'guru-mapel';
    
    // Dashboard
    await takeScreenshot(page, '01-dashboard-default', folder);
    
    // Subjects
    try {
      await page.click('a[href="/subjects"]');
      await wait(WAIT_TIME);
      await takeScreenshot(page, '02-subjects-list', folder);
    } catch (e) {
      console.log('  ⚠️  Subjects page not accessible');
    }
    
    // Assessments
    try {
      await page.click('a[href="/assessments"]');
      await wait(WAIT_TIME);
      await takeScreenshot(page, '03-assessments-list', folder);
    } catch (e) {
      console.log('  ⚠️  Assessments page not accessible');
    }
    
    // Classes
    try {
      await page.click('a[href="/classes"]');
      await wait(WAIT_TIME);
      await takeScreenshot(page, '07-classes-list', folder);
    } catch (e) {
      console.log('  ⚠️  Classes page not accessible');
    }
    
    // Settings
    await page.click('a[href="/settings"]');
    await wait(WAIT_TIME);
    await takeScreenshot(page, '08-settings-default', folder);
    
    await logout(page);
  } catch (e) {
    console.log('  ⚠️  Guru Mapel login failed:', e.message);
  }
}

// Main execution
async function main() {
  console.log('🚀 Starting Complete UI Screenshot Automation...\n');
  console.log(`📁 Screenshots will be saved to: ${SCREENSHOT_DIR}\n`);
  
  const browser = await chromium.launch({ 
    headless: false, // Set to true for headless mode
    slowMo: 100 // Slow down for visibility
  });
  
  const context = await browser.newContext({
    viewport: { width: 1920, height: 1080 }
  });
  
  const page = await context.newPage();
  
  try {
    // Capture all pages
    await captureLoginPage(page);
    await captureAdminPages(page);
    await captureKepalaSekolahPages(page);
    await captureWaliKelasPages(page);
    await captureGuruMapelPages(page);
    
    console.log('\n✅ Screenshot capture completed!');
    console.log(`📁 Check the "${SCREENSHOT_DIR}" folder for all screenshots.\n`);
  } catch (error) {
    console.error('\n❌ Error during screenshot capture:', error);
  } finally {
    await browser.close();
  }
}

// Run the script
main().catch(console.error);






