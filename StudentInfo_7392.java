/**
 * 学生信息类
 */
public class StudentInfo_7392 {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    private String major;

    // 构造函数
    public StudentInfo_7392(String name, int age, String studentId, double gpa, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
        this.major = major;
    }

    // 默认构造函数
    public StudentInfo_7392() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
        this.major = "";
    }

    // Getter 方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public double getGpa() {
        return gpa;
    }

    public String getMajor() {
        return major;
    }

    // Setter 方法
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

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 显示学生信息的方法
    public void displayStudentInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
        System.out.println("专业: " + major);
        System.out.println("===============");
    }

    // 判断学生是否为优秀学生的方法（GPA >= 3.5）
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 计算学生等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }

    // 更新GPA的方法
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值，请输入0.0到4.0之间的值。");
        }
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo_7392 student1 = new StudentInfo_7392("张三", 20, "2023001", 3.8, "计算机科学");
        StudentInfo_7392 student2 = new StudentInfo_7392("李四", 19, "2023002", 3.2, "数学");

        // 显示学生信息
        student1.displayStudentInfo();
        student2.displayStudentInfo();

        // 测试方法
        System.out.println(student1.getName() + " 是优秀学生吗? " + student1.isExcellentStudent());
        System.out.println(student1.getName() + " 的等级: " + student1.getGradeLevel());

        System.out.println(student2.getName() + " 是优秀学生吗? " + student2.isExcellentStudent());
        System.out.println(student2.getName() + " 的等级: " + student2.getGradeLevel());

        // 更新GPA
        student2.updateGpa(3.6);
        System.out.println(student2.getName() + " 更新后的等级: " + student2.getGradeLevel());
    }
}