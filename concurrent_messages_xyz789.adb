with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;

procedure Concurrent_Messages_XYZ789 is
   -- 声明任务类型
   task type Message_Task is
      entry Start(Msg: in String; Count: in Integer);
   end Message_Task;

   -- 任务体实现
   task body Message_Task is
      Local_Msg : String(1..200);
      Local_Count : Integer;
      Len : Natural;
   begin
      accept Start(Msg: in String; Count: in Integer) do
         Local_Msg(1..Msg'Length) := Msg;
         Len := Msg'Length;
         Local_Count := Count;
      end Start;

      for I in 1..Local_Count loop
         Put_Line("[" & Integer'Image(I) & "] " & 
                  Local_Msg(1..Len) & " - Time: " & 
                  Ada.Calendar.Clock'Img);
         delay 0.5; -- 延迟半秒
      end loop;
   end Message_Task;

   -- 创建任务实例
   Hello_Task : Message_Task;
   Ada_Task : Message_Task;
   Parallel_Task : Message_Task;

begin
   Put_Line("Starting concurrent messages program...");
   
   -- 启动各个任务
   Hello_Task.Start("Hello from Task 1!", 3);
   Ada_Task.Start("Ada is great for concurrency!", 2);
   Parallel_Task.Start("Parallel execution in progress...", 4);
   
   Put_Line("All tasks are running concurrently...");
   
   delay 3.0; -- 等待一段时间让任务完成
   
   Put_Line("Program completed.");
end Concurrent_Messages_XYZ789;