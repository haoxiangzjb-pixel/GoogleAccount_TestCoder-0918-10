with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure Parallel_Tasks_ABC123 is
   package Random_Generator is new Ada.Numerics.Float_Random;
   use Random_Generator;
   
   -- 声明一个任务类型
   task type Worker_Task is
      entry Start(ID: in Integer);
   end Worker_Task;
   
   -- 任务类型的具体实现
   task body Worker_Task is
      My_ID : Integer;
      Rand_Gen : Generator;
      Delay_Time : Float;
   begin
      accept Start(ID: in Integer) do
         My_ID := ID;
      end Start;
      
      -- 生成随机延迟时间
      Reset(Rand_Gen);
      Delay_Time := Random(Rand_Gen) * 2.0; -- 0到2秒之间的随机延迟
      
      delay Duration(Delay_Time); -- 随机延迟
      
      Put_Line("Task " & Integer'Image(My_ID) & " is executing with delay " & 
               Float'Image(Delay_Time) & " seconds");
      
      -- 执行一些计算
      declare
         Result : Float := 0.0;
      begin
         for I in 1..1000000 loop
            Result := Result + Float(I) * 0.001;
         end loop;
         Put_Line("Task " & Integer'Image(My_ID) & " completed calculation: " & 
                  Float'Image(Result));
      end;
   end Worker_Task;
   
   -- 声明多个任务实例
   Task_1 : Worker_Task;
   Task_2 : Worker_Task;
   Task_3 : Worker_Task;
   
begin
   Put_Line("Main program starting...");
   
   -- 启动所有任务
   Task_1.Start(1);
   Task_2.Start(2);
   Task_3.Start(3);
   
   Put_Line("All tasks started, waiting for completion...");
   
   -- 主程序等待一段时间以确保所有任务完成
   delay 5.0;
   
   Put_Line("Main program ending.");
end Parallel_Tasks_ABC123;