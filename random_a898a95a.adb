with Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Names is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Random_Names.Generator;
   
   -- 为每个任务定义一个唯一的ID生成器
   package Task_ID_Generator is new Ada.Numerics.Discrete_Random(Integer);
   Task_Gen : Task_ID_Generator.Generator;
   
   task type Worker_Task;
   
   task body Worker_Task is
      Random_Id : Integer;
   begin
      Random_Id := Task_ID_Generator.Random(Task_Gen);
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Random_Id) & " is running");
      delay 0.1; -- 短暂延迟以允许其他任务运行
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Random_Id) & " has completed");
   end Worker_Task;
   
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;
begin
   Task_ID_Generator.Reset(Task_Gen);  -- 初始化随机数生成器
   Ada.Text_IO.Put_Line("Main program starting...");
   delay 0.5; -- 等待所有任务完成
   Ada.Text_IO.Put_Line("Main program ending...");
end Parallel_Tasks;