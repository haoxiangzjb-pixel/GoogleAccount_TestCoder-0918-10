with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Task_Identification;

procedure parallel_msg_12345 is

   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
      Counter : Integer := 1;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
            Ada.Task_Identification.Image(Task_Id) & 
            " printing message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以允许其他任务运行
         Counter := Counter + 1;
      end loop;
   end Printer_Task;
   
   -- 创建多个任务实例
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 在实际应用中，您可能需要使用终止处理程序来等待任务完成
end parallel_msg_12345;