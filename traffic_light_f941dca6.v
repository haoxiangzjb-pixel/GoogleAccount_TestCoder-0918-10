// 交通灯状态机控制器
// 状态：NS_GREEN_EW_RED (南北绿灯，东西红灯)
//       NS_YELLOW_EW_RED (南北黄灯，东西红灯)
//       NS_RED_EW_GREEN (南北红灯，东西绿灯)
//       NS_RED_EW_YELLOW (南北红灯，东西黄灯)

`timescale 1ns / 1ps

module traffic_light_fsm (
    input wire clk,           // 时钟信号
    input wire rst_n,         // 异步复位，低电平有效
    input wire sensor_ns,     // 南北方向车辆检测传感器
    input wire sensor_ew,     // 东西方向车辆检测传感器
    output reg [2:0] light_ns, // 南北方向灯：2=绿，1=黄，0=红
    output reg [2:0] light_ew  // 东西方向灯：2=绿，1=黄，0=红
);

    // 状态定义
    localparam [1:0] S_NS_GREEN = 2'b00;
    localparam [1:0] S_NS_YELLOW = 2'b01;
    localparam [1:0] S_EW_GREEN = 2'b10;
    localparam [1:0] S_EW_YELLOW = 2'b11;

    reg [1:0] current_state;
    reg [1:0] next_state;

    // 计时器
    reg [7:0] timer;
    wire timer_done;

    // 计时器常量（根据实际时钟频率调整）
    localparam GREEN_TIME = 8'd50;   // 绿灯持续时间
    localparam YELLOW_TIME = 8'd10;  // 黄灯持续时间

    // 计时器逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            timer <= 8'd0;
        else if (timer_done)
            timer <= 8'd0;
        else
            timer <= timer + 8'd1;
    end

    assign timer_done = (current_state == S_NS_GREEN || current_state == S_EW_GREEN) ? 
                        (timer >= GREEN_TIME - 1'b1) :
                        (timer >= YELLOW_TIME - 1'b1);

    // 状态寄存器
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= S_NS_GREEN;
        else
            current_state <= next_state;
    end

    // 下一状态逻辑
    always @(*) begin
        case (current_state)
            S_NS_GREEN: begin
                if (timer_done)
                    next_state = S_NS_YELLOW;
                else
                    next_state = S_NS_GREEN;
            end
            S_NS_YELLOW: begin
                if (timer_done)
                    next_state = S_EW_GREEN;
                else
                    next_state = S_NS_YELLOW;
            end
            S_EW_GREEN: begin
                if (timer_done)
                    next_state = S_EW_YELLOW;
                else
                    // 如果南北有车且东西无车，可提前切换
                    if (sensor_ns && !sensor_ew && timer >= GREEN_TIME/2)
                        next_state = S_EW_YELLOW;
                    else
                        next_state = S_EW_GREEN;
            end
            S_EW_YELLOW: begin
                if (timer_done)
                    next_state = S_NS_GREEN;
                else
                    next_state = S_EW_YELLOW;
            end
            default:
                next_state = S_NS_GREEN;
        endcase
    end

    // 输出逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            light_ns <= 3'd2;  // 绿灯
            light_ew <= 3'd0;  // 红灯
        end else begin
            case (current_state)
                S_NS_GREEN: begin
                    light_ns <= 3'd2;  // 绿
                    light_ew <= 3'd0;  // 红
                end
                S_NS_YELLOW: begin
                    light_ns <= 3'd1;  // 黄
                    light_ew <= 3'd0;  // 红
                end
                S_EW_GREEN: begin
                    light_ns <= 3'd0;  // 红
                    light_ew <= 3'd2;  // 绿
                end
                S_EW_YELLOW: begin
                    light_ns <= 3'd0;  // 红
                    light_ew <= 3'd1;  // 黄
                end
                default: begin
                    light_ns <= 3'd2;
                    light_ew <= 3'd0;
                end
            endcase
        end
    end

endmodule
