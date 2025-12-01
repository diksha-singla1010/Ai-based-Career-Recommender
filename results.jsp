<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Congratulations, <%= request.getAttribute("name") %>! Your Career Path</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/result.css">
</head>
<body>
    <div class="container">

        <!-- HERO -->
        <div class="hero">
            <h1>Congratulations, <%= request.getAttribute("name") %>!</h1>
            <p>Your personalized career recommendation is ready</p>
        </div>

        <!-- MAIN MATCH -->
        <div class="match-display">
            <div>
                <div class="career-title">
                    <%= request.getAttribute("recommendation") %>
                </div>
                <div class="confidence">
                    Match Confidence: <strong><%= request.getAttribute("confidence") %></strong>
                </div>
            </div>
            <div class="score-badge">
                <%= request.getAttribute("matchScore") %><span>%</span>
            </div>
        </div>

        <!-- USER METRICS - FIXED WITH ICONS -->
        <div class="metrics">
            <div class="metric">
                <div class="metric-icon"><i class="fas fa-user"></i></div>
                <div class="metric-label">Name</div>
                <div class="metric-value"><%= request.getAttribute("name") %></div>
            </div>
            <div class="metric">
                <div class="metric-icon"><i class="fas fa-graduation-cap"></i></div>
                <div class="metric-label">Education</div>
                <div class="metric-value"><%= request.getAttribute("education") %></div>
            </div>
            <div class="metric">
                <div class="metric-icon"><i class="fas fa-star"></i></div>
                <div class="metric-label">Skill Level</div>
                <div class="metric-value"><%= request.getAttribute("skillStrength") %> / 10</div>
            </div>
        </div>

        <!-- SKILLS & INTERESTS -->
        <div class="skills-interests-container">
            <!-- Skills -->
            <div class="tags-section">
                <div class="tags-title">Your Skills</div>
                <div class="tags">
                    <%
                        String skills = (String) request.getAttribute("skills");
                        if (skills != null && !skills.trim().isEmpty()) {
                            String[] skillArray = skills.split(",\\s*");
                            for (String s : skillArray) {
                                if (!s.trim().isEmpty()) {
                                    out.print("<span class=\"tag\">" + s.trim() + "</span>");
                                }
                            }
                        } else {
                            out.print("<span class=\"tag muted\">No skills selected</span>");
                        }
                    %>
                </div>
            </div>

            <!-- Interests -->
            <div class="tags-section">
                <div class="tags-title">Your Interests</div>
                <div class="tags">
                    <%
                        String interests = (String) request.getAttribute("interests");
                        if (interests != null && !interests.trim().isEmpty()) {
                            String[] interestArray = interests.split(",\\s*");
                            for (String i : interestArray) {
                                if (!i.trim().isEmpty()) {
                                    out.print("<span class=\"tag\">" + i.trim() + "</span>");
                                }
                            }
                        } else {
                            out.print("<span class=\"tag muted\">No interests selected</span>");
                        }
                    %>
                </div>
            </div>
        </div>

        <!-- NEXT STEPS -->
        <div class="steps EFF">
            <div class="section-title">
                Recommended Next Steps
            </div>
            <%
                String[] tips = (String[]) request.getAttribute("nextSteps");
                if (tips != null && tips.length > 0) {
                    for (int i = 0; i < tips.length; i++) {
                        out.println("<div class=\"step\">");
                        out.println("   <div class=\"step-number\">" + (i+1) + "</div>");
                        out.println("   <div class=\"step-text\">" + tips[i] + "</div>");
                        out.println("</div>");
                    }
                } else {
                    out.println("<div class=\"step\"><div class=\"step-text\">Keep exploring and building projects!</div></div>");
                }
            %>
        </div>

        <!-- ACTION BUTTONS -->
        <div class="buttons">
            <a href="<%= request.getContextPath() %>/index.jsp" class="btn btn-primary">
                Take Assessment Again
            </a>
            <a href="<%= request.getContextPath() %>/index.jsp" class="btn btn-secondary">
                Back to Home
            </a>
        </div>

        
    </div>
</body>
</html>