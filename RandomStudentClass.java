/**
 * 学生信息类
 */
public class RandomStudentClass {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 默认构造函数
    public RandomStudentClass() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // 带参数的构造函数
    public RandomStudentClass(String name, int age, String studentId, String major, double gpa) {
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
    
    // 显示学生信息的方法
    public void displayStudentInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }
    
    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A (优秀)";
        } else if (gpa >= 3.0) {
            return "B (良好)";
        } else if (gpa >= 2.0) {
            return "C (及格)";
        } else if (gpa >= 1.0) {
            return "D (不及格)";
        } else {
            return "F (严重不及格)";
        }
    }
    
    // 判断学生是否及格的方法
    public boolean isPassing() {
        return gpa >= 2.0;
    }
    
    // 更新GPA的方法
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值，请输入0.0到4.0之间的数值。");
        }
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "RandomStudentClass{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建一个学生对象
        RandomStudentClass student1 = new RandomStudentClass("张三", 20, "20210001", "计算机科学", 3.6);
        
        // 显示学生信息
        student1.displayStudentInfo();
        
        // 获取成绩等级
        System.out.println("成绩等级: " + student1.getGradeLevel());
        
        // 判断是否及格
        System.out.println("是否及格: " + student1.isPassing());
        
        // 更新GPA
        student1.updateGpa(3.9);
        
        // 显示更新后的信息
        System.out.println("更新后GPA: " + student1.getGpa());
        
        // 使用toString方法
        System.out.println(student1.toString());
    }
}