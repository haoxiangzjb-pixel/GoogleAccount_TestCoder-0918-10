/**
 * 学生信息类
 * 包含学生的基本信息和相关操作方法
 */
public class StudentInfo_892347 {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 默认构造函数
    public StudentInfo_892347() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // 带参数的构造函数
    public StudentInfo_892347(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }
    
    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else if (gpa >= 1.0) {
            return "D";
        } else {
            return "F";
        }
    }
    
    // 判断是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }
    
    // 更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值，GPA应在0.0到4.0之间");
        }
    }
    
    // 显示学生信息
    public void displayStudentInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("成绩等级: " + getGradeLevel());
        System.out.println("是否为优秀学生: " + (isExcellentStudent() ? "是" : "否"));
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "StudentInfo_892347{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建一个学生对象
        StudentInfo_892347 student = new StudentInfo_892347("张三", 20, "2023001", "计算机科学", 3.8);
        
        // 显示学生信息
        student.displayStudentInfo();
        
        System.out.println("\n--- 使用toString方法 ---");
        System.out.println(student.toString());
        
        System.out.println("\n--- 更新GPA ---");
        student.updateGpa(3.9);
        System.out.println("更新后的成绩等级: " + student.getGradeLevel());
        
        // 创建另一个学生对象并测试
        StudentInfo_892347 student2 = new StudentInfo_892347();
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2023002");
        student2.setMajor("数学");
        student2.setGpa(2.5);
        
        System.out.println("\n--- 第二个学生信息 ---");
        student2.displayStudentInfo();
    }
}