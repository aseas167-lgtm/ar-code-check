<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <meta name="theme-color" content="#5b46f6" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent" />
  <meta name="apple-mobile-web-app-title" content="VYRO" />
  <title>VYRO — تطبيق التواصل والملف الشخصي</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <style>
    body {
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
      -webkit-tap-highlight-color: transparent;
      overscroll-behavior-y: none;
    }
    .vyro-gradient {
      background: linear-gradient(135deg, #5b46f6 0%, #8b5cf6 50%, #c084fc 100%);
    }
    @keyframes splashFade {
      0% { opacity: 1; transform: scale(1); }
      80% { opacity: 1; transform: scale(1.03); }
      100% { opacity: 0; transform: scale(0.98); pointer-events: none; }
    }
    .splash-hide {
      animation: splashFade 0.55s ease forwards;
    }
    /* أنماط الشعارات / الثيمات */
    body[data-theme="ocean"] .vyro-gradient { background: linear-gradient(135deg, #0284c7 0%, #06b6d4 50%, #38bdf8 100%); }
    body[data-theme="sunset"] .vyro-gradient { background: linear-gradient(135deg, #ea580c 0%, #f43f5e 50%, #fb7185 100%); }
    body[data-theme="emerald"] .vyro-gradient { background: linear-gradient(135deg, #059669 0%, #10b981 50%, #34d399 100%); }
    body[data-theme="dark"] .vyro-gradient { background: linear-gradient(135deg, #1e293b 0%, #334155 50%, #475569 100%); }
    .no-scrollbar::-webkit-scrollbar { display: none; }
    .no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
  </style>
</head>
<body class="bg-slate-950 text-slate-900 min-h-screen flex items-center justify-center sm:p-4">
  <div id="app" class="w-full sm:max-w-[420px] bg-white h-[100dvh] sm:h-[860px] sm:max-h-[94dvh] sm:rounded-[40px] shadow-2xl flex flex-col relative overflow-hidden sm:ring-8 sm:ring-slate-800">
    <!-- شاشة البداية -->
    <div id="splashScreen" class="absolute inset-0 z-50 vyro-gradient flex flex-col items-center justify-center text-white select-none">
      <div class="w-20 h-20 rounded-3xl bg-white/20 backdrop-blur flex items-center justify-center text-4xl font-extrabold shadow-xl">V</div>
      <div class="mt-4 text-2xl font-extrabold tracking-widest">VYRO</div>
      <div class="mt-1 text-xs text-white/80">جاري تشغيل التطبيق...</div>
    </div>

    <!-- شريط علوي للشاشات الكبيرة -->
    <div class="hidden sm:flex justify-center pt-2 pb-1 bg-white">
      <div class="w-24 h-1.5 rounded-full bg-slate-200"></div>
    </div>

    <!-- الهيدر -->
    <header class="sticky top-0 z-20 bg-white/95 backdrop-blur border-b border-slate-200 px-4 py-3 flex items-center justify-between">
      <div class="flex items-center gap-1">
        <button id="favBtn" class="p-2 rounded-xl hover:bg-slate-100 active:scale-95 transition text-slate-700" title="المفضلة" type="button">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
          </svg>
        </button>
        <button id="themeBtn" class="p-2 rounded-xl hover:bg-slate-100 active:scale-95 transition text-indigo-600" title="تغيير الشعار واللون" type="button">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M7 21a4 4 0 01-4-4V5a2 2 0 012-2h4a2 2 0 012 2v12a4 4 0 01-4 4zm0 0h12a2 2 0 002-2v-4a2 2 0 00-2-2h-2.343M11 7.343l1.657-1.657a2 2 0 012.828 0l2.829 2.829a2 2 0 010 2.828l-8.486 8.485M7 17h.01"/>
          </svg>
        </button>
      </div>
      <div class="flex items-center gap-1.5">
        <span id="brandLogoBadge" class="w-6 h-6 rounded-lg vyro-gradient text-white text-xs font-extrabold flex items-center justify-center shadow-sm">V</span>
        <div id="brandLogoText" class="text-xl font-extrabold tracking-wider text-indigo-600">VYRO</div>
      </div>
      <button id="msgBtn" class="p-2 rounded-xl hover:bg-slate-100 active:scale-95 transition text-slate-700" title="الرسائل" type="button">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
        </svg>
      </button>
    </header>

    <!-- المحتوى الرئيسي -->
    <main class="flex-1 overflow-y-auto px-4 py-5 space-y-5">
      <!-- تبويب الملف الشخصي -->
      <section id="tab-profile" class="space-y-5">
        <div class="flex flex-col items-center text-center">
          <div id="avatarBox" class="w-24 h-24 rounded-full vyro-gradient flex items-center justify-center text-white text-3xl font-bold shadow-md overflow-hidden ring-4 ring-indigo-100">
            <span id="avatarLetter">V</span>
            <img id="avatarImg" src="" alt="الصورة الشخصية" class="w-full h-full object-cover hidden" onerror="this.classList.add('hidden'); document.getElementById('avatarLetter').classList.remove('hidden');" />
          </div>
          <h1 id="displayName" class="mt-3 text-xl font-bold text-slate-900">مستخدم VYRO</h1>
          <p id="displayUsername" class="text-sm text-slate-500">@your_username</p>
          <p id="displayBio" class="mt-2 text-sm text-slate-600 max-w-xs"></p>
        </div>

        <div class="grid grid-cols-3 gap-2 text-center bg-slate-50 rounded-2xl p-3 border border-slate-100">
          <div>
            <div id="followingCount" class="text-lg font-bold text-slate-900">0</div>
            <div class="text-xs text-slate-500">يتابع</div>
          </div>
          <div>
            <div id="followersCount" class="text-lg font-bold text-slate-900">0</div>
            <div class="text-xs text-slate-500">متابعون</div>
          </div>
          <div>
            <div id="postsCount" class="text-lg font-bold text-slate-900">0</div>
            <div class="text-xs text-slate-500">منشورات</div>
          </div>
        </div>

        <button id="openEditBtn" class="w-full py-3 rounded-2xl vyro-gradient text-white font-semibold shadow-md hover:opacity-95 active:scale-[0.99] transition" type="button">
          تعديل الملف الشخصي
        </button>

        <div class="space-y-3">
          <h2 class="text-sm font-bold text-slate-700">منشوراتي</h2>
          <div id="userPostsList" class="space-y-3"></div>
        </div>
      </section>

      <!-- تبويب النشر -->
      <section id="tab-create" class="hidden space-y-4">
        <h2 class="text-lg font-bold text-slate-900">إنشاء منشور جديد</h2>
        <textarea id="postInput" rows="3" placeholder="اكتب شيئاً تشاركه مع متابعيك..." class="w-full rounded-2xl border border-slate-300 p-3 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"></textarea>

        <div class="grid grid-cols-2 gap-2">
          <label class="cursor-pointer border border-dashed border-indigo-300 bg-indigo-50/50 hover:bg-indigo-50 rounded-2xl p-3 flex flex-col items-center justify-center gap-1 text-indigo-700 text-xs font-semibold transition">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/></svg>
            <span>إضافة صورة</span>
            <input id="postImageInput" type="file" accept="image/*" class="hidden" />
          </label>
          <label class="cursor-pointer border border-dashed border-purple-300 bg-purple-50/50 hover:bg-purple-50 rounded-2xl p-3 flex flex-col items-center justify-center gap-1 text-purple-700 text-xs font-semibold transition">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z"/></svg>
            <span>إضافة فيديو / ريلز</span>
            <input id="postVideoInput" type="file" accept="video/*" class="hidden" />
          </label>
        </div>

        <div id="postMediaPreview" class="hidden relative rounded-2xl overflow-hidden border border-slate-200 bg-slate-900">
          <button id="removePostMediaBtn" type="button" class="absolute top-2 left-2 z-10 w-7 h-7 rounded-full bg-black/60 text-white text-sm flex items-center justify-center">×</button>
          <img id="postImagePreview" src="" alt="معاينة الصورة" class="hidden w-full max-h-60 object-cover" />
          <video id="postVideoPreview" controls class="hidden w-full max-h-60 bg-black"></video>
        </div>

        <label class="flex items-center gap-2 text-xs text-slate-600 bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 cursor-pointer">
          <input id="postAsReelCheck" type="checkbox" class="rounded text-indigo-600 focus:ring-indigo-500" />
          <span>نشر الفيديو أيضاً في قسم <strong>الريلزات</strong></span>
        </label>

        <button id="publishPostBtn" class="w-full py-3 rounded-2xl vyro-gradient text-white font-semibold shadow-md active:scale-[0.99] transition" type="button">
          نشر الآن
        </button>
      </section>

      <!-- تبويب الريلزات -->
      <section id="tab-reels" class="hidden space-y-3">
        <div class="flex items-center justify-between">
          <h2 class="text-lg font-bold text-slate-900">ريلزات VYRO</h2>
          <button id="addReelQuickBtn" type="button" class="text-xs font-semibold text-white vyro-gradient px-3 py-1.5 rounded-xl active:scale-95 transition">+ رفع ريلز</button>
        </div>
        <div id="reelsFeedList" class="space-y-4"></div>
      </section>

      <!-- تبويب البحث -->
      <section id="tab-search" class="hidden space-y-4">
        <h2 class="text-lg font-bold text-slate-900">بحث عن حسابات أو منشورات</h2>
        <input id="searchInput" type="search" placeholder="ابحث باليوزر (@username) أو كلمة..." class="w-full rounded-2xl border border-slate-300 px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500" />
        <div class="space-y-2">
          <h3 class="text-xs font-bold text-slate-500">الحسابات</h3>
          <div id="searchUsersResults" class="space-y-2"></div>
        </div>
        <div class="space-y-2">
          <h3 class="text-xs font-bold text-slate-500">المنشورات</h3>
          <div id="searchResults" class="space-y-3"></div>
        </div>
      </section>
    </main>

    <!-- شريط التنقل السفلي -->
    <nav class="sticky bottom-0 z-20 bg-white/95 backdrop-blur border-t border-slate-200 grid grid-cols-5 text-center pt-2 pb-3 sm:pb-2">
      <button data-tab="profile" class="nav-btn flex flex-col items-center gap-0.5 py-1 text-indigo-600 font-semibold text-[11px] active:scale-95 transition" type="button">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/></svg>
        <span>حسابي</span>
      </button>
      <button data-tab="reels" class="nav-btn flex flex-col items-center gap-0.5 py-1 text-slate-500 text-[11px] active:scale-95 transition" type="button">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M14.752 11.168l-3.197-2.132A1 1 0 0010 9.87v4.263a1 1 0 001.555.832l3.197-2.132a1 1 0 000-1.664z"/><path stroke-linecap="round" stroke-linejoin="round" d="M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
        <span>ريلزات</span>
      </button>
      <button data-tab="create" class="nav-btn flex flex-col items-center gap-0.5 py-1 text-slate-500 text-[11px] active:scale-95 transition" type="button">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>
        <span>نشر</span>
      </button>
      <button data-tab="search" class="nav-btn flex flex-col items-center gap-0.5 py-1 text-slate-500 text-[11px] active:scale-95 transition" type="button">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35M17 11A6 6 0 115 11a6 6 0 0112 0z"/></svg>
        <span>بحث</span>
      </button>
      <button data-tab="home" class="nav-btn flex flex-col items-center gap-0.5 py-1 text-slate-500 text-[11px] active:scale-95 transition" type="button">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 12l9-9 9 9M5 10v10a1 1 0 001 1h3m10-11v10a1 1 0 01-1 1h-3m-6 0h6"/></svg>
        <span>الرئيسية</span>
      </button>
    </nav>
  </div>

  <!-- نافذة تعديل الملف الشخصي -->
  <div id="editModal" class="fixed inset-0 z-50 bg-black/50 hidden items-center justify-center p-4">
    <div class="bg-white w-full max-w-md rounded-3xl p-5 space-y-4 shadow-2xl">
      <div class="flex items-center justify-between">
        <h3 class="text-lg font-bold text-slate-900">تعديل الملف الشخصي</h3>
        <button id="closeEditBtn" class="text-slate-400 hover:text-slate-700 text-xl leading-none" type="button">&times;</button>
      </div>
      <form id="editProfileForm" class="space-y-3">
        <div class="flex items-center gap-3 bg-slate-50 border border-slate-200 rounded-2xl p-3">
          <div id="editAvatarPreviewBox" class="w-14 h-14 rounded-full vyro-gradient text-white flex items-center justify-center text-xl font-bold overflow-hidden shrink-0">
            <span id="editAvatarLetter">V</span>
            <img id="editAvatarPreviewImg" src="" alt="معاينة الصورة" class="w-full h-full object-cover hidden" />
          </div>
          <div class="flex-1 min-w-0">
            <div class="text-xs font-bold text-slate-800">صورة الملف الشخصي</div>
            <div class="text-[11px] text-slate-500">اختر صورة من الهاتف أو الصق رابطاً</div>
          </div>
        </div>
        <div>
          <label class="block text-xs font-semibold text-slate-600 mb-1">الاسم الظاهر</label>
          <input id="inputName" type="text" required class="w-full rounded-xl border border-slate-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500" />
        </div>
        <div>
          <label class="block text-xs font-semibold text-slate-600 mb-1">اسم المستخدم (@username)</label>
          <input id="inputUsername" type="text" required class="w-full rounded-xl border border-slate-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500" />
        </div>
        <div>
          <label class="block text-xs font-semibold text-slate-600 mb-1">النبذة التعريفية</label>
          <textarea id="inputBio" rows="2" class="w-full rounded-xl border border-slate-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"></textarea>
        </div>
        <div>
          <label class="block text-xs font-semibold text-slate-600 mb-1">رابط الصورة الشخصية (اختياري)</label>
          <input id="inputAvatarUrl" type="url" placeholder="https://..." class="w-full rounded-xl border border-slate-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500" />
        </div>
        <div>
          <label class="block text-xs font-semibold text-slate-600 mb-1">أو اختر صورة من جهازك</label>
          <div class="flex items-center gap-3">
            <input id="inputAvatarFile" type="file" accept="image/*" class="block w-full text-xs text-slate-600 file:mr-2 file:py-2 file:px-3 file:rounded-xl file:border-0 file:bg-indigo-50 file:text-indigo-700 file:font-semibold hover:file:bg-indigo-100" />
            <button type="button" id="clearAvatarBtn" class="px-3 py-2 rounded-xl bg-slate-100 text-slate-600 text-xs font-semibold shrink-0">إزالة</button>
          </div>
          <p id="avatarUploadStatus" class="text-[11px] text-slate-500 mt-1"></p>
        </div>
        <div class="flex gap-2 pt-2">
          <button type="submit" class="flex-1 py-2.5 rounded-xl vyro-gradient text-white font-semibold text-sm">حفظ التغييرات</button>
          <button type="button" id="cancelEditBtn" class="px-4 py-2.5 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm">إلغاء</button>
        </div>
      </form>
    </div>
  </div>

  <!-- إشعار منبثق -->
  <div id="toast" class="fixed bottom-24 left-1/2 -translate-x-1/2 z-50 bg-slate-900 text-white text-xs px-4 py-2.5 rounded-full shadow-lg hidden"></div>

  <script>
    const STORAGE_KEY = 'vyro_app_state_v1';
    const defaultContacts = [
      { id: 'ali', name: 'علي حسن', username: 'ali_h', bio: 'مصمم واجهات', status: 'متصل الآن' },
      { id: 'noor', name: 'نور الهدى', username: 'noor_dev', bio: 'مطورة ويب', status: 'نشطة مؤخراً' },
      { id: 'sara', name: 'سارة كريم', username: 'sara_k', bio: 'صانعة محتوى', status: 'متصلة' }
    ];
    const defaultState = {
      theme: 'default',
      profile: { name: 'مستخدم VYRO', username: 'your_username', bio: 'أهلاً بك في ملفك الشخصي على VYRO.', avatarUrl: '', following: 0, followers: 0 },
      posts: [],
      reels: [
        { id: 'r1', author: 'علي حسن', username: 'ali_h', caption: 'أول ريلز تجريبي على منصة VYRO ✨', likes: 124, liked: false, videoUrl: '', color: 'from-indigo-600 via-purple-600 to-fuchsia-500' },
        { id: 'r2', author: 'نور الهدى', username: 'noor_dev', caption: 'تصميم واجهة تطبيق متكامل بلغة HTML 🤍', likes: 89, liked: false, videoUrl: '', color: 'from-cyan-600 via-sky-500 to-blue-600' }
      ],
      contacts: defaultContacts,
      messages: {
        ali: [{ id: 1, sender: 'them', text: 'أهلاً بك في VYRO! كيف يبدو التطبيق معك؟', time: '06:50 م' }],
        noor: [{ id: 1, sender: 'them', text: 'تمت إضافة المراسلة بنجاح.', time: '06:52 م' }],
        sara: [{ id: 1, sender: 'them', text: 'مرحباً! جرّب إرسال رسالة الآن.', time: '06:55 م' }]
      }
    };

    const THEMES = [
      { id: 'default', label: 'بنفسجي VYRO', letter: 'V' },
      { id: 'ocean', label: 'أزرق محيطي', letter: 'V' },
      { id: 'sunset', label: 'غروب ناري', letter: 'V' },
      { id: 'emerald', label: 'أخضر زمردي', letter: 'V' },
      { id: 'dark', label: 'رمادي داكن', letter: 'V' }
    ];

    function applyTheme(themeId) {
      document.body.dataset.theme = themeId || 'default';
      state.theme = themeId || 'default';
      const found = THEMES.find(t => t.id === state.theme) || THEMES[0];
      const badge = document.getElementById('brandLogoBadge');
      if (badge) badge.textContent = found.letter;
    }

    function cloneDefault() {
      return JSON.parse(JSON.stringify(defaultState));
    }

    function loadState() {
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        if (!raw) return cloneDefault();
        const parsed = JSON.parse(raw);
        return {
          theme: parsed.theme || 'default',
          profile: { ...defaultState.profile, ...(parsed.profile || {}) },
          posts: Array.isArray(parsed.posts) ? parsed.posts : [],
          reels: Array.isArray(parsed.reels) && parsed.reels.length ? parsed.reels : cloneDefault().reels,
          contacts: Array.isArray(parsed.contacts) && parsed.contacts.length ? parsed.contacts : cloneDefault().contacts,
          messages: parsed.messages && typeof parsed.messages === 'object' ? parsed.messages : cloneDefault().messages
        };
      } catch {
        return cloneDefault();
      }
    }

    function saveState() {
      try { localStorage.setItem(STORAGE_KEY, JSON.stringify(state)); } catch {}
    }

    let state = loadState();
    let activeContactId = state.contacts[0]?.id || 'ali';
    let isChatOpen = false;
    let contactQuery = '';

    function showToast(msg) {
      const toast = document.getElementById('toast');
      toast.textContent = msg;
      toast.classList.remove('hidden');
      clearTimeout(showToast._t);
      showToast._t = setTimeout(() => toast.classList.add('hidden'), 2200);
    }

    function escapeHtml(str) {
      return String(str).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
    }

    function renderPosts(container, list) {
      if (!list.length) {
        container.innerHTML = '<div class="text-center text-sm text-slate-400 py-6 bg-slate-50 rounded-2xl">لا توجد منشورات بعد.</div>';
        return;
      }
      container.innerHTML = list.map(p => {
        const mediaHtml = p.imageUrl
          ? `<img src="${escapeHtml(p.imageUrl)}" alt="صورة المنشور" class="mt-2.5 w-full rounded-xl max-h-72 object-cover border border-slate-100" />`
          : (p.videoUrl ? `<video src="${escapeHtml(p.videoUrl)}" controls class="mt-2.5 w-full rounded-xl max-h-72 bg-black"></video>` : '');
        return `
        <article class="border border-slate-200 rounded-2xl p-3.5 bg-white shadow-sm">
          <div class="flex items-center justify-between text-xs text-slate-500 mb-1.5">
            <span class="font-semibold text-slate-800">${escapeHtml(state.profile.name)} <span class="text-slate-400 font-normal">@${escapeHtml(state.profile.username)}</span></span>
            <span>${escapeHtml(p.time || '')}</span>
          </div>
          ${p.text ? `<p class="text-sm text-slate-700 whitespace-pre-line">${escapeHtml(p.text)}</p>` : ''}
          ${mediaHtml}
        </article>
      `;
      }).join('');
    }

    function renderReels() {
      const container = document.getElementById('reelsFeedList');
      if (!container) return;
      if (!state.reels.length) {
        container.innerHTML = '<div class="text-center text-sm text-slate-400 py-8 bg-slate-50 rounded-2xl">لا توجد ريلزات بعد.</div>';
        return;
      }
      container.innerHTML = state.reels.map(r => `
        <div class="relative rounded-3xl overflow-hidden shadow-md bg-gradient-to-br ${escapeHtml(r.color || 'from-slate-800 to-slate-900')} min-h-[380px] flex flex-col justify-end text-white">
          ${r.videoUrl ? `<video src="${escapeHtml(r.videoUrl)}" controls playsinline class="absolute inset-0 w-full h-full object-cover"></video>` : `
            <div class="absolute inset-0 flex flex-col items-center justify-center opacity-25 pointer-events-none">
              <svg class="w-16 h-16" fill="currentColor" viewBox="0 0 24 24"><path d="M8 5v14l11-7z"/></svg>
              <span class="text-xs mt-1 font-bold tracking-widest">VYRO REEL</span>
            </div>
          `}
          <div class="relative z-10 bg-gradient-to-t from-black/80 via-black/30 to-transparent p-4 flex items-end justify-between gap-3">
            <div class="min-w-0">
              <div class="text-sm font-bold">${escapeHtml(r.author)} <span class="text-xs font-normal text-white/75">@${escapeHtml(r.username)}</span></div>
              <p class="text-xs text-white/90 mt-1 line-clamp-2">${escapeHtml(r.caption || '')}</p>
            </div>
            <div class="flex flex-col items-center gap-2 shrink-0">
              <button type="button" data-reel-like="${escapeHtml(r.id)}" class="reel-like-btn w-10 h-10 rounded-full bg-white/20 backdrop-blur flex items-center justify-center active:scale-90 transition ${r.liked ? 'text-rose-400' : 'text-white'}">
                <svg class="w-5 h-5" fill="${r.liked ? 'currentColor' : 'none'}" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/></svg>
              </button>
              <span class="text-[11px] font-bold">${r.likes || 0}</span>
            </div>
          </div>
        </div>
      `).join('');

      container.querySelectorAll('.reel-like-btn').forEach(btn => {
        btn.addEventListener('click', () => {
          const target = state.reels.find(item => String(item.id) === String(btn.dataset.reelLike));
          if (!target) return;
          target.liked = !target.liked;
          target.likes = Math.max(0, (target.likes || 0) + (target.liked ? 1 : -1));
          saveState();
          renderReels();
        });
      });
    }
    function render() {
      applyTheme(state.theme);
      renderProfile();
      renderReels();
      renderChat();
      runSearch();
    }

    function switchTab(tabName) {
      const tabs = ['profile', 'reels', 'create', 'search', 'home', 'messages'];
      tabs.forEach(t => {
        const el = document.getElementById(`tab-${t}`);
        if (el) el.classList.toggle('hidden', t !== tabName);
      });
      document.querySelectorAll('.nav-btn').forEach(btn => {
        const active = btn.dataset.tab === tabName;
        btn.classList.toggle('text-indigo-600', active);
        btn.classList.toggle('font-semibold', active);
        btn.classList.toggle('text-slate-500', !active);
      });
      if (tabName === 'messages') {
        isChatOpen = false;
        renderChat();
      }
      if (tabName === 'reels') renderReels();
    }
    let pendingPostImageUrl = '';
    let pendingPostVideoUrl = '';

    function clearPostMedia() {
      pendingPostImageUrl = '';
      pendingPostVideoUrl = '';
      document.getElementById('postImageInput').value = '';
      document.getElementById('postVideoInput').value = '';
      document.getElementById('postImagePreview').classList.add('hidden');
      document.getElementById('postVideoPreview').classList.add('hidden');
      document.getElementById('postVideoPreview').src = '';
      document.getElementById('postMediaPreview').classList.add('hidden');
    }

    document.getElementById('postImageInput').addEventListener('change', async (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      try {
        pendingPostVideoUrl = '';
        pendingPostImageUrl = await compressImageToDataUrl(file, 720, 0.82);
        const imgPrev = document.getElementById('postImagePreview');
        const vidPrev = document.getElementById('postVideoPreview');
        vidPrev.classList.add('hidden');
        vidPrev.src = '';
        imgPrev.src = pendingPostImageUrl;
        imgPrev.classList.remove('hidden');
        document.getElementById('postMediaPreview').classList.remove('hidden');
      } catch (err) {
        showToast(err.message || 'تعذر تحميل الصورة');
      }
    });

    document.getElementById('postVideoInput').addEventListener('change', (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      pendingPostImageUrl = '';
      pendingPostVideoUrl = URL.createObjectURL(file);
      const imgPrev = document.getElementById('postImagePreview');
      const vidPrev = document.getElementById('postVideoPreview');
      imgPrev.classList.add('hidden');
      vidPrev.src = pendingPostVideoUrl;
      vidPrev.classList.remove('hidden');
      document.getElementById('postMediaPreview').classList.remove('hidden');
      document.getElementById('postAsReelCheck').checked = true;
    });

    document.getElementById('removePostMediaBtn').addEventListener('click', clearPostMedia);
    document.getElementById('addReelQuickBtn').addEventListener('click', () => switchTab('create'));

    document.getElementById('publishPostBtn').addEventListener('click', () => {
      const input = document.getElementById('postInput');
      const text = input.value.trim();
      if (!text && !pendingPostImageUrl && !pendingPostVideoUrl) {
        return showToast('اكتب كلاماً أو اختر صورة أو فيديو');
      }
      const now = new Date().toLocaleTimeString('ar-IQ', { hour: '2-digit', minute: '2-digit' });
      const newPost = {
        id: Date.now(),
        text,
        time: now,
        imageUrl: pendingPostImageUrl || '',
        videoUrl: pendingPostVideoUrl || ''
      };
      state.posts.unshift(newPost);

      if (pendingPostVideoUrl && document.getElementById('postAsReelCheck').checked) {
        state.reels.unshift({
          id: `reel_${Date.now()}`,
          author: state.profile.name,
          username: state.profile.username,
          caption: text || 'ريلز جديد على VYRO',
          likes: 0,
          liked: false,
          videoUrl: pendingPostVideoUrl,
          color: 'from-slate-900 to-slate-800'
        });
      }

      saveState();
      input.value = '';
      clearPostMedia();
      document.getElementById('postAsReelCheck').checked = false;
      render();
      switchTab(newPost.videoUrl ? 'reels' : 'profile');
      showToast('تم النشر بنجاح');
    });

    function runSearch() {
      const q = (document.getElementById('searchInput').value || '').trim().toLowerCase().replace(/^@+/, '');
      const usersWrap = document.getElementById('searchUsersResults');
      if (usersWrap) {
        const matchedUsers = q
          ? state.contacts.filter(c => c.username.toLowerCase().includes(q) || c.name.toLowerCase().includes(q))
          : state.contacts;
        if (!matchedUsers.length) {
          usersWrap.innerHTML = '<div class="text-xs text-slate-400 bg-slate-50 rounded-xl p-3 text-center">لا يوجد حساب مطابق لليوزر.</div>';
        } else {
          usersWrap.innerHTML = matchedUsers.map(c => `
            <div class="flex items-center justify-between gap-2 bg-white border border-slate-200 rounded-2xl p-2.5">
              <div class="flex items-center gap-2.5 min-w-0">
                <div class="w-9 h-9 rounded-full vyro-gradient text-white flex items-center justify-center text-xs font-bold shrink-0">${escapeHtml(c.name.trim().charAt(0) || 'V')}</div>
                <div class="min-w-0">
                  <div class="text-xs font-bold text-slate-900 truncate">${escapeHtml(c.name)}</div>
                  <div class="text-[11px] text-indigo-600">@${escapeHtml(c.username)}</div>
                </div>
              </div>
              <button type="button" data-msg-user="${escapeHtml(c.id)}" class="search-msg-btn px-3 py-1.5 rounded-xl bg-indigo-50 text-indigo-600 text-[11px] font-semibold shrink-0">مراسلة</button>
            </div>
          `).join('');
          usersWrap.querySelectorAll('.search-msg-btn').forEach(btn => {
            btn.addEventListener('click', () => {
              activeContactId = btn.dataset.msgUser;
              switchTab('messages');
              isChatOpen = true;
              renderChat();
            });
          });
        }
      }
      const filtered = q ? state.posts.filter(p => (p.text || '').toLowerCase().includes(q)) : state.posts;
      renderPosts(document.getElementById('searchResults'), filtered);
    }

    document.getElementById('themeBtn').addEventListener('click', () => {
      const idx = THEMES.findIndex(t => t.id === state.theme);
      const next = THEMES[(idx + 1) % THEMES.length];
      applyTheme(next.id);
      saveState();
      showToast(`تم تغيير الشعار إلى: ${next.label}`);
    });

    document.getElementById('inputAvatarUrl').addEventListener('input', (e) => {
      const val = e.target.value.trim();
      if (val) {
        pendingAvatarDataUrl = null;
        avatarCleared = false;
        syncEditAvatarPreview(val, document.getElementById('inputName').value);
      }
    });

    document.getElementById('clearAvatarBtn').addEventListener('click', () => {
      pendingAvatarDataUrl = null;
      avatarCleared = true;
      document.getElementById('inputAvatarFile').value = '';
      document.getElementById('inputAvatarUrl').value = '';
      syncEditAvatarPreview('', document.getElementById('inputName').value);
      document.getElementById('avatarUploadStatus').textContent = 'ستتم إزالة الصورة عند الحفظ.';
    });

    document.getElementById('editProfileForm').addEventListener('submit', (e) => {
      e.preventDefault();
      state.profile.name = document.getElementById('inputName').value.trim() || 'مستخدم VYRO';
      state.profile.username = (document.getElementById('inputUsername').value.trim() || 'your_username').replace(/^@+/, '');
      state.profile.bio = document.getElementById('inputBio').value.trim();
      const urlVal = document.getElementById('inputAvatarUrl').value.trim();
      if (pendingAvatarDataUrl) {
        state.profile.avatarUrl = pendingAvatarDataUrl;
      } else if (urlVal) {
        state.profile.avatarUrl = urlVal;
      } else if (avatarCleared) {
        state.profile.avatarUrl = '';
      }
      saveState();
      render();
      closeEditModal();
      showToast('تم حفظ تعديلات الملف الشخصي');
    });

    document.getElementById('publishPostBtn').addEventListener('click', () => {
      const input = document.getElementById('postInput');
      const text = input.value.trim();
      if (!text) return showToast('اكتب نص المنشور أولاً');
      const now = new Date().toLocaleTimeString('ar-IQ', { hour: '2-digit', minute: '2-digit' });
      state.posts.unshift({ id: Date.now(), text, time: now });
      saveState();
      input.value = '';
      render();
      switchTab('profile');
      showToast('تم نشر المنشور');
    });

    function runSearch() {
      const q = (document.getElementById('searchInput').value || '').trim().toLowerCase();
      const filtered = q ? state.posts.filter(p => p.text.toLowerCase().includes(q)) : state.posts;
      renderPosts(document.getElementById('searchResults'), filtered);
    }
    document.getElementById('searchInput').addEventListener('input', runSearch);
    document.getElementById('favBtn').addEventListener('click', () => showToast('قائمة المفضلة جاهزة'));
    document.getElementById('msgBtn').addEventListener('click', () => switchTab('messages'));

    render();
    window.addEventListener('load', () => {
      const splash = document.getElementById('splashScreen');
      setTimeout(() => splash.classList.add('splash-hide'), 450);
    });

    try {
      const manifest = { name: 'VYRO', short_name: 'VYRO', start_url: '.', display: 'standalone', background_color: '#5b46f6', theme_color: '#5b46f6' };
      const blob = new Blob([JSON.stringify(manifest)], { type: 'application/json' });
      const link = document.createElement('link');
      link.rel = 'manifest';
      link.href = URL.createObjectURL(blob);
      document.head.appendChild(link);
    } catch {}
  </script>
</body>
</html>
