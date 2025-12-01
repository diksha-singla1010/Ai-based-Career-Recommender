package career;

import java.io.*;
import java.util.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CareerRecommendationServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String skills = request.getParameter("skills");
        String interests = request.getParameter("interests");
        String education = request.getParameter("education");
        int skillStrength = Integer.parseInt(request.getParameter("skillStrength"));
        
        if (skills == null) skills = "";
        if (interests == null) interests = "";
        
        CareerMatch bestMatch = findBestCareerMatch(skills.toLowerCase().trim(), 
            interests.toLowerCase().trim(), education, skillStrength);
        
        request.setAttribute("name", name);
        request.setAttribute("skills", skills);
        request.setAttribute("interests", interests);
        request.setAttribute("education", education);
        request.setAttribute("skillStrength", skillStrength);
        request.setAttribute("recommendation", bestMatch.career);
        request.setAttribute("matchScore", String.format("%.0f", bestMatch.score));
        request.setAttribute("confidence", getConfidenceLevel(bestMatch.score));
        request.setAttribute("nextSteps", bestMatch.tips);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/results.jsp");
        dispatcher.forward(request, response);
    }
    
    private CareerMatch findBestCareerMatch(String skills, String interests, String education, int strength) {
        List<CareerMatch> matches = new ArrayList<>();
        List<String[]> careers = readCSV();
        
        for (String[] career : careers) {
            String careerName = getField(career, 4);
            String dbSkills = getField(career, 1).toLowerCase();
            String dbInterests = getField(career, 2).toLowerCase();
            String dbEducation = getField(career, 3);
            double baseScore = Double.parseDouble(getField(career, 5));
            
            double skillMatch = calculateSimilarity(skills, dbSkills);
            double interestMatch = calculateSimilarity(interests, dbInterests);
            double eduMatch = education.equalsIgnoreCase(dbEducation) ? 1.0 : 0.6;
            
            double finalScore = baseScore + (skillMatch * 15) + (interestMatch * 10) + (eduMatch * 8) + (strength * 0.3);
            matches.add(new CareerMatch(careerName, Math.min(finalScore, 98), getTips(careerName)));
        }
        
        Collections.sort(matches, (a, b) -> Double.compare(b.score, a.score));
        return matches.get(0);
    }
    
    private List<String[]> readCSV() {
        List<String[]> records = new ArrayList<>();
        
        // ✅ WEB-INF/classes/career/ path (from src)
        InputStream is = getServletContext().getResourceAsStream("/career/careers_training.csv");
        
        // ✅ WebContent/ path (RECOMMENDED)
        if (is == null) {
            is = getServletContext().getResourceAsStream("/careers_training.csv");
        }
        
        if (is == null) {
            throw new RuntimeException("CSV not found! Put 'careers_training.csv' in WebContent/");
        }
        
        try (BufferedReader br = new BufferedReader(new InputStreamReader(is))) {
            br.readLine(); // Skip header
            String line;
            while ((line = br.readLine()) != null) {
                List<String> fields = parseCSVLine(line);
                if (fields.size() >= 6) {
                    records.add(fields.toArray(new String[0]));
                }
            }
            System.out.println("✅ CSV loaded: " + records.size() + " careers");
        } catch (IOException e) {
            throw new RuntimeException("CSV read error!", e);
        }
        return records;
    }
    
    private List<String> parseCSVLine(String line) {
        List<String> fields = new ArrayList<>();
        boolean inQuotes = false;
        StringBuilder field = new StringBuilder();
        
        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (c == '"') {
                inQuotes = !inQuotes;
            } else if (c == ',' && !inQuotes) {
                fields.add(field.toString().trim().replace("\"", ""));
                field = new StringBuilder();
            } else {
                field.append(c);
            }
        }
        fields.add(field.toString().trim().replace("\"", ""));
        return fields;
    }
    
    private String getField(String[] row, int index) {
        if (row != null && index < row.length && row[index] != null) {
            return row[index].trim();
        }
        return "";
    }
    
    private double calculateSimilarity(String input, String target) {
        if (input.isEmpty() || target.isEmpty()) return 0.4;
        
        String[] inputWords = input.split(",");
        Set<String> targetWords = new HashSet<>();
        for (String word : target.split(",")) {
            targetWords.add(word.trim());
        }
        
        int matches = 0;
        for (String word : inputWords) {
            if (targetWords.contains(word.trim())) matches++;
        }
        return Math.min(1.0, matches / (double) Math.max(inputWords.length, 1));
    }
    
    private String[] getTips(String career) {
        if (career.toLowerCase().contains("data") || career.toLowerCase().contains("ai")) {
            return new String[]{"Master Python & ML", "Kaggle projects", "AWS ML cert"};
        } else if (career.toLowerCase().contains("front") || career.toLowerCase().contains("react")) {
            return new String[]{"Master React.js", "Portfolio projects", "Next.js"};
        } else if (career.toLowerCase().contains("back") || career.toLowerCase().contains("java")) {
            return new String[]{"Spring Boot + JPA", "REST APIs", "Docker"};
        } else if (career.toLowerCase().contains("devops") || career.toLowerCase().contains("cloud")) {
            return new String[]{"AWS cert", "CI/CD", "Kubernetes"};
        }
        return new String[]{"Code daily", "Dev communities", "Real projects"};
    }
    
    private String getConfidenceLevel(double score) {
        if (score >= 90) return "Excellent";
        if (score >= 80) return "Very Strong";
        if (score >= 70) return "Good";
        return "Fair";
    }
    
    private static class CareerMatch {
        String career; double score; String[] tips;
        CareerMatch(String career, double score, String[] tips) {
            this.career = career; this.score = score; this.tips = tips;
        }
    }
}
