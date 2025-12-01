<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>AI Career Advisor - Pinterest Style</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">
</head>
<body>
    <div class="pinterest-container">
        <!-- Header -->
        <div class="header-card">
            <h1>AI Career Advisor</h1>
            <p class="subtitle">Discover your dream tech career using intelligent matching</p>
        </div>

        <!-- Main Form -->
        <form action="CareerRecommendationServlet" method="post" id="careerForm" class="form-card">
            <div class="card-title">
                Personal Info
            </div>
            <div class="input-group">
                <input type="text" name="name" placeholder="Your full name" required maxlength="50">
            </div>

            <div class="input-group">
                <select name="education" required>
                    <option value="">Your Education Level</option>
                    <option value="High School">High School</option>
                    <option value="Bachelor">Bachelor's Degree</option>
                    <option value="Master">Master's Degree</option>
                    <option value="PhD">PhD/Doctorate</option>
                </select>
            </div>

            <div class="card-title">
                Select Your Skills
            </div>
            <div class="skills-grid">
                <label class="skill-tag" onclick="toggleSkill(this)">Java</label>
                <label class="skill-tag" onclick="toggleSkill(this)">Python</label>
                <label class="skill-tag" onclick="toggleSkill(this)">SQL</label>
                <label class="skill-tag" onclick="toggleSkill(this)">JavaScript</label>
                <label class="skill-tag" onclick="toggleSkill(this)">HTML/CSS</label>
                <label class="skill-tag" onclick="toggleSkill(this)">AI/ML</label>
                <label class="skill-tag" onclick="toggleSkill(this)">React</label>
                <label class="skill-tag" onclick="toggleSkill(this)">Cloud</label>
                <label class="skill-tag" onclick="toggleSkill(this)">Spring Boot</label>
                <label class="skill-tag" onclick="toggleSkill(this)">Docker</label>
                <label class="skill-tag" onclick="toggleSkill(this)">Flutter</label>
                <label class="skill-tag" onclick="toggleSkill(this)">Node.js</label>
                <input type="hidden" name="skills" id="skillsInput">
            </div>

            <div class="card-title">
                Your Interests
            </div>
            <div class="interests-grid">
                <label class="skill-tag" onclick="toggleInterest(this)">AI Research</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Web Development</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Data Science</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Mobile Apps</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Cloud & DevOps</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Cybersecurity</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Blockchain</label>
                <label class="skill-tag" onclick="toggleInterest(this)">Game Development</label>
                <input type="hidden" name="interests" id="interestsInput">
            </div>

            <div class="strength-section">
                <div style="font-size: 18px; margin-bottom: 10px;">Skill Confidence Level</div>
                <input type="range" class="strength-slider" name="skillStrength" min="1" max="10" value="6">
                <div class="strength-value" id="strengthValue">6/10</div>
            </div>

            <div class="action-buttons">
                <button type="button" class="demo-btn" onclick="fillDemoData()">
                    Demo
                </button>
                <button type="submit" class="submit-btn" id="submitBtn">
                    Get AI Recommendation
                </button>
            </div>
        </form>

        <!-- Features -->
        <div class="features">
            <div class="feature-card">
                <i class="fas fa-brain feature-icon" style="color: #667eea;"></i>
                <div style="font-size: 18px; font-weight: 600; margin-bottom: 10px;">Smart Matching</div>
                <div>1000+ real career paths analyzed</div>
            </div>
            <div class="feature-card">
                <i class="fas fa-bolt feature-icon" style="color: #f093fb;"></i>
                <div style="font-size: 18px; font-weight: 600; margin-bottom: 10px;">Instant Results</div>
                <div>No waiting — lightning fast</div>
            </div>
            <div class="feature-card">
                <i class="fas fa-shield-alt feature-icon" style="color: #ffd43b;"></i>
                <div style="font-size: 18px; font-weight: 600; margin-bottom: 10px;">100% Private</div>
                <div>Your data never leaves your browser</div>
            </div>
        </div>
    </div>

    <script>
        function toggleSkill(el) {
            el.classList.toggle('selected');
            updateHiddenInput('skillsInput', '.skills-grid .skill-tag.selected');
        }

        function toggleInterest(el) {
            el.classList.toggle('selected');
            updateHiddenInput('interestsInput', '.interests-grid .skill-tag.selected');
        }

        function updateHiddenInput(inputId, selector) {
            const selected = Array.from(document.querySelectorAll(selector))
                .map(el => el.textContent.trim())
                .join(', ');
            document.getElementById(inputId).value = selected;
        }

        document.querySelector('[name="skillStrength"]').addEventListener('input', function() {
            document.getElementById('strengthValue').textContent = this.value + '/10';
        });

        document.getElementById('careerForm').addEventListener('submit', function() {
            const btn = document.getElementById('submitBtn');
            btn.innerHTML = 'AI Thinking...';
            btn.disabled = true;
        });

        function fillDemoData() {
            document.querySelectorAll('.skill-tag').forEach(tag => tag.classList.remove('selected'));

            // Demo: Java Full Stack
            document.querySelectorAll('.skills-grid .skill-tag')[0].click(); // Java
            document.querySelectorAll('.skills-grid .skill-tag')[3].click(); // JavaScript
            document.querySelectorAll('.skills-grid .skill-tag')[6].click(); // React
            document.querySelectorAll('.skills-grid .skill-tag')[8].click(); // Spring Boot

            document.querySelectorAll('.interests-grid .skill-tag')[1].click(); // Web Development

            document.querySelector('[name="name"]').value = 'Alex Rivera';
            document.querySelector('[name="education"]').value = 'Bachelor';
            document.querySelector('[name="skillStrength"]').value = 8;
            document.getElementById('strengthValue').textContent = '8/10';
        }
    </script>
</body>
</html>