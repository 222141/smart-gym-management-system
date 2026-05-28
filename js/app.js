// Local Mock Database Architecture Models Data Store Collections
const db = {
    users: [
        { id: 1, name: "System Administrator", role: "admin", username: "admin" },
        { id: 2, name: "Sam Perera", role: "trainer", username: "sam_coach", phone: "0711112222", email: "sam@smartgym.com" },
        { id: 3, name: "Nimal Silva", role: "trainer", username: "nimal_coach", phone: "0777894561", email: "nimal@smartgym.com" }
    ],
    members: [
        { id: 101, name: "John Doe", username: "john_gym", email: "john@gmail.com", phone: "0722223333", planId: 1, trainerId: 2, status: "active", workoutId: 801 },
        { id: 102, name: "Sarah Connor", username: "sarah_gym", email: "sarah@gmail.com", phone: "0704854599", planId: 2, trainerId: 3, status: "active", workoutId: 802 }
    ],
    plans: {
        1: { name: "Monthly Basic Pack", price: 3000 },
        2: { name: "VIP Annual Package", price: 30000 }
    },
    payments: [
        { id: 501, memberName: "John Doe", amount: 3000, method: "Cash", date: "2026-05-10" },
        { id: 502, memberName: "Sarah Connor", amount: 30000, method: "Visa Card", date: "2026-05-18" }
    ],
    workouts: [
        { id: 801, planName: "Beginner Weight Loss", description: "30 Mins Cardio Treadmill, Light weights high repetitions structural split." },
        { id: 802, planName: "Hypertrophy Mass Builder", description: "Heavy compounded compound lifs (Squats, Bench) - 4 sets x 8 reps." }
    ]
};

// Global Current Session Access Instance Object
let currentSession = {
    name: "",
    role: "",
    userData: null
};

// Unified Application Core Screen Router Engine
function navigateTo(screenId, setupCallback) {
    document.querySelectorAll('.screen').forEach(screen => {
        screen.classList.remove('active');
    });
    
    const activeScreen = document.getElementById(screenId);
    if (activeScreen) {
        activeScreen.classList.add('active');
    }
    
    if (setupCallback) {
        setupCallback();
    }
}

// MULTI-USER DYNAMIC ROUTING RULES EVALUATOR
function handleLogin() {
    const userIn = document.getElementById('username').value.trim().toLowerCase();
    const passIn = document.getElementById('password').value.trim();

    if (!userIn || !passIn) {
        alert("Please completely fill out both fields.");
        return;
    }

    // Rule 1: Evaluate System Admin
    if (userIn === "admin" && passIn === "admin123") {
        currentSession = { name: "System Administrator", role: "admin", userData: null };
        setupDashboardView();
        return;
    }

    // Rule 2: Evaluate Staff Trainers Collection
    const trainerMatch = db.users.find(u => u.role === "trainer" && u.username === userIn);
    if (trainerMatch) {
        if (passIn === "trainer123") {
            currentSession = { name: trainerMatch.name, role: "trainer", userData: trainerMatch };
            setupDashboardView();
        } else {
            alert("Invalid password for trainer account.");
        }
        return;
    }

    // Rule 3: Evaluate Regular Gym Users/Members Collection
    const memberMatch = db.members.find(m => m.username === userIn);
    if (memberMatch) {
        if (passIn === "member123") {
            currentSession = { name: memberMatch.name, role: "member", userData: memberMatch };
            setupDashboardView();
        } else {
            alert("Invalid password for gym user account.");
        }
        return;
    }

    // Final Fallback Error
    alert("Authentication Failure: Username not found inside database registers.");
}

// CONFIGURE VIEW PRIVILEGES BASED ON ACTIVE ROLE CAPABILITIES
function setupDashboardView() {
    // 1. Assign Name and Header Tags
    document.getElementById('user-display-name').innerText = currentSession.name;
    
    const tag = document.getElementById('user-role-tag');
    tag.innerText = currentSession.role.toUpperCase();

    // 2. Extract DOM Node references
    const metricsRow = document.getElementById('admin-metrics-row');
    const staffNavGrid = document.getElementById('staff-nav-grid');
    const memberFrame = document.getElementById('member-personal-frame');
    const memberAddBtn = document.getElementById('add-member-btn');

    // 3. Apply Visibility Logic Condition Blocks
    if (currentSession.role === "admin") {
        metricsRow.style.display = "flex";
        staffNavGrid.style.display = "grid";
        memberFrame.style.display = "none";
        if(memberAddBtn) memberAddBtn.style.display = "block"; // Admin can register members
        
        navigateTo('dashboard-screen', initDashboardMetrics);
        
    } else if (currentSession.role === "trainer") {
        metricsRow.style.display = "none";     // Trainers don't see business revenues
        staffNavGrid.style.display = "grid";    // Trainers can use management views
        memberFrame.style.display = "none";
        if(memberAddBtn) memberAddBtn.style.display = "none"; // Trainers can view, but not create members
        
        navigateTo('dashboard-screen');
        
    } else if (currentSession.role === "member") {
        metricsRow.style.display = "none";     // Users don't see company metrics
        staffNavGrid.style.display = "none";    // Users don't see employee controls
        memberFrame.style.display = "block";    // Show user personal cards
        
        navigateTo('dashboard-screen', renderPersonalClientPortal);
    }
}

// USER SCREEN ACTION: POPULATE PERSONAL TRAINING METRICS LOG CARD
function renderPersonalClientPortal() {
    const member = currentSession.userData;
    if(!member) return;

    // Fetch relational database maps
    const activePlan = db.plans[member.planId]?.name || "Custom Contract Package";
    const activeTrainer = db.users.find(u => u.id === member.trainerId)?.name || "Unassigned General Coaching staff";
    const routine = db.workouts.find(w => w.id === member.workoutId);

    // Inject parameters straight into layout
    document.getElementById('user-assigned-plan').innerText = activePlan;
    document.getElementById('user-assigned-trainer').innerText = activeTrainer;
    document.getElementById('user-workout-title').innerText = routine ? routine.planName : "Rest Period";
    document.getElementById('user-workout-desc').innerText = routine ? routine.description : "No workout program loaded for today by your physical instructor.";
}

// VIEW METRICS ENGINE: AGGREGATE DASHBOARD SUMMARY REPORT NUMBERS
function initDashboardMetrics() {
    document.getElementById('metric-members').innerText = db.members.length;
    const trainersCount = db.users.filter(u => u.role === 'trainer').length;
    document.getElementById('metric-trainers').innerText = trainersCount;
    
    const totalRevenue = db.payments.reduce((sum, item) => sum + item.amount, 0);
    document.getElementById('metric-revenue').innerText = 'LKR ' + totalRevenue.toLocaleString();
}

// MANAGEMENT RENDERING ENGINE MODULE PANELS
function renderMembers() {
    const list = document.getElementById('members-list');
    list.innerHTML = "";
    db.members.forEach(m => {
        const pName = db.plans[m.planId]?.name || "Plan";
        const tName = db.users.find(u => u.id === m.trainerId)?.name || "Staff";
        list.innerHTML += `
            <div class="card">
                <span class="status-badge">${m.status}</span>
                <h3>${m.name}</h3>
                <p>Email: ${m.email} | Tel: ${m.phone}</p>
                <p style="margin-top: 4px; color: #FF6600;">Plan: ${pName} | Coach: ${tName}</p>
            </div>
        `;
    });
}

function openMemberModal() {
    document.getElementById('member-modal').style.display = 'block';
    const ddown = document.getElementById('m-trainer');
    ddown.innerHTML = "";
    db.users.filter(u => u.role === 'trainer').forEach(t => {
        ddown.innerHTML += `<option value="${t.id}">${t.name}</option>`;
    });
}

function closeMemberModal() {
    document.getElementById('member-modal').style.display = 'none';
    document.getElementById('m-name').value = "";
    document.getElementById('m-email').value = "";
    document.getElementById('m-phone').value = "";
}

function saveNewMember() {
    const name = document.getElementById('m-name').value.trim();
    const email = document.getElementById('m-email').value.trim();
    const phone = document.getElementById('m-phone').value.trim();
    const planId = parseInt(document.getElementById('m-plan').value);
    const trainerId = parseInt(document.getElementById('m-trainer').value);

    if(!name || !email || !phone) {
        alert("All fields are mandatory.");
        return;
    }

    const usernameStr = name.toLowerCase().replace(/\s+/g, '_') + "_gym";
    db.members.push({
        id: db.members.length + 101,
        name, username: usernameStr, email, phone, planId, trainerId, status: "active", workoutId: 801
    });

    db.payments.push({
        id: db.payments.length + 501, memberName: name, amount: db.plans[planId].price, method: "Cash Setup", date: new Date().toISOString().split('T')[0]
    });

    alert("New Gym Member added successfully!");
    closeMemberModal();
    renderMembers();
}

function renderTrainers() {
    const list = document.getElementById('trainers-list');
    list.innerHTML = "";
    db.users.filter(u => u.role === 'trainer').forEach(t => {
        list.innerHTML += `
            <div class="card">
                <h3>${t.name}</h3>
                <p>System Login User ID: <strong>${t.username}</strong></p>
                <p>Contact Email: ${t.email} | Mobile: ${t.phone}</p>
            </div>
        `;
    });
}

function renderPayments() {
    const list = document.getElementById('payments-list');
    list.innerHTML = "";
    db.payments.forEach(p => {
        list.innerHTML += `
            <div class="card">
                <h3>Receipt #SG-${p.id}</h3>
                <p>Payee Client: <strong>${p.memberName}</strong></p>
                <p>Amount Settled: <span style="color:#FF6600; font-weight:bold;">LKR ${p.amount.toLocaleString()}</span> via ${p.method}</p>
                <p style="font-size: 11px; margin-top:3px;">Timestamp: ${p.date}</p>
            </div>
        `;
    });
}

function renderWorkouts() {
    const list = document.getElementById('workouts-list');
    list.innerHTML = "";
    db.workouts.forEach(w => {
        list.innerHTML += `
            <div class="card">
                <h3>${w.planName}</h3>
                <p style="margin-top: 5px; font-style: italic;">"${w.description}"</p>
            </div>
        `;
    });
}

function handleLogout() {
    document.getElementById('username').value = "";
    document.getElementById('password').value = "";
    currentSession = { name: "", role: "", userData: null };
    navigateTo('login-screen');
}
