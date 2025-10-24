public class TestRandomStudentClass {
    public static void main(String[] args) {
        // 创建一个RandomStudentClass实例
        RandomStudentClass student = new RandomStudentClass("张三", 20, "2023001", "计算机科学", 3.8);
        
        // 显示学生信息
        student.displayInfo();
        
        // 测试getGradeLevel方法
        System.out.println("Grade Level: " + student.getGradeLevel());
        
        // 测试isExcellentStudent方法
        System.out.println("Is Excellent Student: " + student.isExcellentStudent());
        
        // 测试toString方法
        System.out.println(student.toString());
        
        // 测试setter方法
        student.setGpa(3.9);
        System.out.println("Updated GPA: " + student.getGpa());
        System.out.println("Updated Grade Level: " + student.getGradeLevel());
    }
}