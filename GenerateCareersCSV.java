package career;
import java.io.FileWriter;
import java.io.IOException;
import java.util.*;

public class GenerateCareersCSV {
    public static void main(String[] args) {
        List<String[]> careers = Arrays.asList(
            new String[]{"Software Engineer", "java,spring,sql", "web development", "Bachelor", "85.5"},
            new String[]{"Data Scientist", "python,pandas,sql", "data science", "Master", "84.2"},
            new String[]{"Frontend Developer", "javascript,react,html", "ui/ux design", "Bachelor", "82.8"},
            new String[]{"Full Stack Developer", "java,js,react,sql", "fullstack web", "Bachelor", "90.1"},
            new String[]{"Data Analyst", "sql,excel,python", "data analysis", "Bachelor", "78.9"},
            new String[]{"DevOps Engineer", "docker,kubernetes,aws", "devops ci/cd", "Bachelor", "85.3"},
            new String[]{"Cloud Architect", "aws,azure,terraform", "cloud infrastructure", "Master", "89.7"},
            new String[]{"AI/ML Engineer", "python,tensorflow,pytorch", "machine learning", "Master", "87.4"},
            new String[]{"Blockchain Developer", "solidity,ethereum", "blockchain", "Master", "80.6"},
            new String[]{"Backend Developer", "java,spring boot,kafka", "enterprise java", "Bachelor", "88.2"},
            new String[]{"React Developer", "react,nextjs", "modern web", "Bachelor", "86.5"},
            new String[]{"Angular Developer", "angular,typescript", "enterprise frontend", "Bachelor", "81.2"},
            new String[]{"Node.js Developer", "node,express", "nodejs apis", "Bachelor", "84.1"},
            new String[]{"PHP Developer", "php,laravel", "web development", "Bachelor", "77.8"},
            new String[]{".NET Developer", "c#,asp.net", "enterprise .net", "Bachelor", "83.4"},
            new String[]{"Golang Developer", "go,golang", "high performance", "Bachelor", "86.0"},
            new String[]{"Rust Developer", "rust", "systems programming", "Bachelor", "82.3"},
            new String[]{"iOS Developer", "swift,ios", "ios development", "Bachelor", "85.9"},
            new String[]{"Android Developer", "kotlin,android", "android development", "Bachelor", "84.7"},
            new String[]{"Flutter Developer", "flutter,dart", "cross platform", "Bachelor", "83.8"}
        );
        
        try (FileWriter writer = new FileWriter("careers_training_1000.csv")) {
            writer.write("id,skills,interests,education,career,match_score\n");
            
            Random rand = new Random();
            for (int i = 1; i <= 1000; i++) {
                String[] career = careers.get(rand.nextInt(careers.size()));
                double score = Double.parseDouble(career[4]) + (rand.nextDouble() - 0.5) * 5;
                writer.write(String.format("%d,\"%s\",\"%s\",\"%s\",\"%s\",%.1f\n",
                    i, career[1], career[2], career[3], career[0], score));
            }
            System.out.println("✅ 1000 records created: careers_training_1000.csv");
            System.out.println("📁 Saved in Eclipse project root!");
        } catch (IOException e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
