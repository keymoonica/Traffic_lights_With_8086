OUT_A8255_ MACRO  X,Y
               MOV DX, X
               MOV AL, Y
               OUT DX, AL
ENDM

;8255 端口定义
; 8255A-1 (LCD显示) - Y5控制
A8255_1A EQU 050H      ; 端口A
A8255_1B EQU 052H      ; 端口B  
A8255_1C EQU 054H      ; 端口C
A8255_1CTRL EQU 056H   ; 控制寄存器

; 8255A-2 (东西方向红绿灯和数码管) - Y1控制
A8255_2A EQU 010H      ; 端口A - 东方向红绿灯(PA0-2) 
A8255_2B EQU 012H      ; 端口B - 西方向红绿灯(PB0-2)
A8255_2C EQU 014H      ; 端口C - 东西数码管段码(PC0-7)
A8255_2CTRL EQU 016H   ; 控制寄存器

; 8255A-3 (南北方向红绿灯和数码管) - Y3控制
A8255_3A EQU 030H      ; 端口A - 南方向红绿灯(PA0-2) 
A8255_3B EQU 032H      ; 端口B -  北方向红绿灯(PB0-2)
A8255_3C EQU 034H      ; 端口C - 南北数码管段码(PC0-7)
A8255_3CTRL EQU 036H   ; 控制寄存器

; 8255A-4 (按钮控制) - Y7控制
A8255_4A EQU 070H      ; 端口A - 东西数码管位选(PA0-PA1)
A8255_4B EQU 072H      ; 端口B - 南北数码管位选(PB0-PB1)
A8255_4C EQU 074H      ; 端口C - 按钮输入 (PC0-PC3)
A8255_4CTRL EQU 076H   ; 控制寄存器

; 8253A 定时器/计数器定义
; 8253A 定时器/计数器端口地址定义 - Y9控制
CNT0_8253 EQU 090H     ; 计数器0 - 用于定时中断
CTRL_8253 EQU 096H     ; 控制寄存器

; 8253A控制字定义
; 控制字格式：SC1 SC0 RL1 RL0 M2 M1 M0 BCD
CNT0_CTRL EQU 00110110B  ; 计数器0：读写双字节，方式3，二进制

; 8259A 中断控制器定义
; 8259A 中断控制器端口地址定义 - Y11控制
ICW1_PORT EQU 0B0H     ; 初始化命令字1 (A0=0)
OCW1_PORT EQU 0B2H     ; 操作命令字1 (A0=1)
ICW2_OCW2_PORT EQU 0B2H ; 初始化命令字2/操作命令字2 (A0=1)
ICW4_PORT EQU 0B2H     ; 初始化命令字4 (A0=1)

; 8259A控制字定义
ICW1_8259 EQU 00010011B  ; 边沿触发，单片8259，需要ICW4
ICW2_8259 EQU 00100000B  ; 中断向量号基址20H
ICW4_8259 EQU 00000001B  ; 8086模式，非自动EOI

PIC_CMD_PORT EQU 0B0H    ; 8259 命令端口（A0=0，用于 EOI）
; 中断向量地址定义
IRQ0_VECTOR EQU 20H     ; IRQ0中断向量号

; 8251A 串口定义
UART_DATA  EQU 0D0H      ; 8251A 数据端口 (CS=0DH, A1=0)
UART_CTRL  EQU 0D2H      ; 8251A 控制/状态端口 (CS=0DH, A1=1)

;                 LCD相关常量定义
PORTA EQU A8255_1A; LCD数据输出口
PORTB EQU A8255_1B; LCD控制信号口
PORTC EQU A8255_1C; LCD辅助信号口
PCONT EQU A8255_1CTRL

; LCD指令定义 
RESET   EQU 11100010B 
DISP_ON EQU 10101111B 
DISP_NOR EQU 10100110B 
DISP_ALL EQU 10100100B
LINE0   EQU 01000000B 
PAGE0   EQU 10110000B 
COLHIGH EQU 00010000B 
COLLOW  EQU 00000000B 
ADCA    EQU 10100000B 

;                       红绿灯相关定义
; 红绿灯控制位
; 东方向灯控制位 (PA0-2)
EAST_RED    EQU 00000001B      ; PA0
EAST_YELLOW EQU 00000010B      ; PA1
EAST_GREEN  EQU 00000100B      ; PA2
EAST_ALL_OFF EQU 00000000B     ; 全部关闭

; 西方向灯控制位 (PB0-2)
WEST_RED    EQU 00000001B      ; PB0
WEST_YELLOW EQU 00000010B      ; PB1
WEST_GREEN  EQU 00000100B      ; PB2
WEST_ALL_OFF EQU 00000000B     ; 全部关闭

; 南方向灯控制位 (PA0-2)
SOUTH_RED    EQU 00000001B     ; PA0
SOUTH_YELLOW EQU 00000010B     ; PA1
SOUTH_GREEN  EQU 00000100B     ; PA2
SOUTH_ALL_OFF EQU 00000000B    ; 全部关闭

; 北方向灯控制位 (PB0-2)
NORTH_RED    EQU 00000001B     ; PB0
NORTH_YELLOW EQU 00000010B     ; PB1
NORTH_GREEN  EQU 00000100B     ; PB2 
NORTH_ALL_OFF EQU 00000000B    ; 全部关闭

; 数码管位选控制 (东西方向: PA0=十位, PA1=个位)
DIGIT_TENS_SELECT  EQU 00000001B  ; PA0=1
DIGIT_UNITS_SELECT EQU 00000010B  ; PA1=1
DIGIT_BOTH_OFF     EQU 00000000B  ; PA0=PA1=0

; 数码管位选控制 (南北方向: PB0=十位, PB1=个位)
DIGIT_TENS_SELECT_NS  EQU 00000001B  ; PB0=1
DIGIT_UNITS_SELECT_NS EQU 00000010B  ; PB1=1
DIGIT_BOTH_OFF_NS     EQU 00000000B  ; PB0=PB1=0

; 按钮定义
BUTTON_EAST  EQU 11111110B     ; PC0=0 时表示东按钮按下
BUTTON_WEST  EQU 11111101B     ; PC1=0 时表示西按钮按下
BUTTON_SOUTH EQU 11111011B     ; PC2=0 时表示南按钮按下
BUTTON_NORTH EQU 11110111B     ; PC3=0 时表示北按钮按下
BUTTON_NONE  EQU 11111111B     ; 无按钮按下（所有位为1）

; 内存 (RAM) 地址定义 (基于 6264 RAM，每片 8KB)
RAM_BASE_ADDR  EQU   0D500H       ; 修改后的起始地址 (0D500H * 16 = 0D5000H)  


DATA SEGMENT
;                      LCD部分
; 16x16 汉字点阵数据 （你的学校学院，微机课程设计）

    CNI DB 000H,080H,060H,0F8H,007H,040H,020H,018H,00FH,008H,0C8H,008H,008H,028H,018H,000H,001H,000H,000H,0FFH,000H,010H,00CH,003H,040H,080H,07FH,000H,001H,006H,018H,000H;"你",0
    CDE  DB 000H,0F8H,00CH,00BH,008H,008H,0F8H,040H,030H,08FH,008H,008H,008H,0F8H,000H,000H,000H,07FH,021H,021H,021H,021H,07FH,000H,000H,000H,043H,080H,040H,03FH,000H,000H;"的",1
    CXUE1  DB 040H,030H,011H,096H,090H,090H,091H,096H,090H,090H,098H,014H,013H,050H,030H,000H,004H,004H,004H,004H,004H,044H,084H,07EH,006H,005H,004H,004H,004H,004H,004H,000H;"学",2
    CXIAO  DB 010H,010H,0D0H,0FFH,090H,010H,080H,048H,028H,009H,00EH,008H,028H,048H,088H,000H,004H,003H,000H,0FFH,000H,001H,080H,080H,043H,02CH,010H,02CH,043H,080H,080H,000H;"校",3
    CXUE DB 040H,030H,011H,096H,090H,090H,091H,096H,090H,090H,098H,014H,013H,050H,030H,000H,004H,004H,004H,004H,004H,044H,084H,07EH,006H,005H,004H,004H,004H,004H,004H,000H;"学",4
    CYUAN DB 000H,0FEH,022H,05AH,086H,010H,00CH,024H,024H,025H,026H,024H,024H,014H,00CH,000H,000H,0FFH,004H,008H,007H,080H,041H,031H,00FH,001H,001H,03FH,041H,041H,071H,000H;"院",5

    CWEI DB 010H,088H,0C4H,033H,080H,09EH,090H,09FH,090H,09EH,020H,0D8H,017H,0F0H,010H,000H,001H,000H,0FFH,080H,040H,03EH,002H,002H,03EH,010H,088H,067H,018H,067H,080H,000H;"微",6
    CJI DB 010H,010H,0D0H,0FFH,090H,010H,000H,0FEH,002H,002H,002H,0FEH,000H,000H,000H,000H,004H,003H,000H,0FFH,000H,083H,060H,01FH,000H,000H,000H,03FH,040H,040H,078H,000H;"机",7
    CXI DB 000H,000H,022H,032H,02AH,0A6H,0A2H,062H,021H,011H,009H,081H,001H,000H,000H,000H,042H,022H,013H,00BH,042H,082H,07EH,002H,002H,00AH,012H,023H,046H,000H,000H;"系",8
    CTONG DB 020H,030H,0ACH,063H,030H,000H,088H,0C8H,0A8H,099H,08EH,088H,0A8H,0C8H,088H,000H,022H,067H,022H,012H,012H,080H,040H,030H,00FH,000H,000H,03FH,040H,040H,071H,000H;"统",9
    CKE DB 040H,042H,0CCH,000H,000H,000H,0FEH,092H,092H,0FEH,092H,092H,0FEH,000H,000H,000H,000H,000H,03FH,010H,008H,022H,012H,00AH,006H,0FFH,006H,00AH,012H,022H,020H,000H;"课",10
    CCHENG DB 024H,024H,0A4H,0FEH,023H,022H,000H,03EH,022H,022H,022H,022H,022H,03EH,000H,000H,008H,006H,001H,0FFH,001H,006H,040H,049H,049H,049H,07FH,049H,049H,049H,041H,000H;"程",11
    CSHE DB 040H,040H,042H,0CCH,000H,040H,0A0H,09EH,082H,082H,082H,09EH,0A0H,020H,020H,000H,000H,000H,000H,03FH,090H,088H,040H,043H,02CH,010H,028H,046H,041H,080H,080H,000H;"设",12
    CJII DB 040H,040H,042H,0CCH,000H,040H,040H,040H,040H,0FFH,040H,040H,040H,040H,040H,000H,000H,000H,000H,07FH,020H,010H,000H,000H,000H,0FFH,000H,000H,000H,000H,000H,000H;"计",13


   ; 姓名汉字点阵数据 (张三)
   CZHANG  DB 002H,0E2H,022H,022H,03EH,080H,080H,0FFH,080H,0A0H,090H,088H,086H,080H,080H,000H,000H,043H,082H,042H,03EH,000H,000H,0FFH,040H,021H,006H,008H,010H,020H,040H,000H;"张",14
   CSAN  DB 000H,004H,084H,084H,084H,084H,084H,084H,084H,084H,084H,084H,084H,004H,000H,000H,020H,020H,020H,020H,020H,020H,020H,020H,020H,020H,020H,020H,020H,020H,020H,000H;"三",15
   CKONG DB 000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H,000H;"空",16
   ; 8x16 半角数字点阵数据（0，1，2，3，7，空格）
    C0 DB 000H,000H,0F0H,0F8H,008H,068H,0F8H,0F0H,000H,000H,007H,00FH,00BH,008H,00FH,007H  
    C1 DB 000H,020H,020H,030H,0F8H,0F8H,000H,000H,000H,000H,000H,000H,00FH,00FH,000H,000H  
    C2 DB 000H,030H,038H,008H,088H,0F8H,070H,000H,000H,00CH,00EH,00BH,009H,008H,008H,000H     
    C3 DB 000H,030H,038H,088H,088H,0F8H,070H,000H,000H,006H,00EH,008H,008H,00FH,007H,000H    
    C7 DB 000H,008H,008H,088H,0E8H,078H,018H,000H,000H,000H,00EH,00FH,001H,000H,000H,000H      
    C10 DB 00H,00H,00H,00H,00H,00H,00H,00H 
       DB 00H,00H,00H,00H,00H,00H,00H,00H
       
    TEMP DB 32 DUP(0) ; 临时字模数据区
    X    DB 0      ; LCD列坐标
    Y    DB 0      ; LCD行坐标

;                        红绿灯 
; 交通灯控制变量
    ; 状态定义:
    ; 0: 南北红/东西绿    (东西绿灯55秒，南北红灯60秒)
    ; 1: 南北红/东西黄    (东西黄灯5秒，南北红灯继续倒计时)
    ; 2: 南北绿/东西红    (南北绿灯55秒，东西红灯60秒)
    ; 3: 南北黄/东西红    (南北黄灯5秒，东西红灯继续倒计时)
    
    TRAFFIC_STATE   DB 0        
    COUNTDOWN_N_S   DB 60       ; 南北方向倒计时
    COUNTDOWN_E_W   DB 55       ; 东西方向倒计时
    
    TIMER_COUNTER   DW 100      ; 10ms计数器
    
    ; 数码管段码表 (共阴极)
    ; 格式: 0-9 对应段码
    SEG_TABLE       DB 3FH, 06H, 5BH, 4FH, 66H, 6DH, 7DH, 07H, 7FH, 6FH
    
    ; 数码管十位/个位缓存（避免重复 DIV）
    EW_TENS   DB 0
    EW_UNITS  DB 0
    NS_TENS   DB 0
    NS_UNITS  DB 0

    ; 数码管扫描控制
    SCAN_BIT        DB 0        ; 0:显示十位, 1:显示个位
    
     ; 警用控制
    POLICE_MODE     DB 0        ; 0=正常, 1=交警模式
    POLICE_DIR      DB 0        ; 0=无, 1=东, 2=西, 3=南, 4=北       
    
    ; 按钮状态处理
    BUTTON_STATE    DB 0FFH     ; 当前按钮状态（初始为无按钮）
    BUTTON_DEBOUNCE DB 0        ; 去抖动计数器
    BUTTON_FLAG     DB 0        ; 按钮已处理标志
    OLD_POLICE_MODE DB 0
    OLD_POLICE_DIR  DB 0
    
    ; 保存中断向量
    OLD_INT_20_OFFSET DW ?
    OLD_INT_20_SEGMENT DW ?
    
    ; 临时变量
    TEMP_BYTE       DB ?

    RAM_DATA      DB 0       ; 用于存储当前发送的数据字节

;存储器部分
    RAM_WRITE_PTR  DW 0000H      ; RAM 写偏移（字节）
    LOG_COUNT      DW 0        ; 记录条数
    RAM_SAVE_REQ DB 0    ; RAM 写请求标志  

; 定义各状态对应的显示字符串
    UART_SEND_FLAG DB 0  ; 0: 不发送, 1: 需要发送
    MSG_ST0  DB ' E[G] S[R] W[G] N[R]', 0DH, 0AH, '$' ; 东西绿，南北红
    MSG_ST1  DB ' E[Y] S[R] W[Y] N[R]', 0DH, 0AH, '$' ; 东西黄，南北红
    MSG_ST2  DB ' E[R] S[G] W[R] N[G]', 0DH, 0AH, '$' ; 东西红，南北绿
    MSG_ST3  DB ' E[R] S[Y] W[R] N[Y]', 0DH, 0AH, '$' ; 东西红，南北黄
    MSG_P1  DB ' POLICE: E [G]', 0DH, 0AH, '$' ; 交警模式1
    MSG_P2  DB ' POLICE: W [G]', 0DH, 0AH, '$' ; 交警模式2
    MSG_P3  DB ' POLICE: S [G]', 0DH, 0AH, '$' ; 交警模式3
    MSG_P4  DB ' POLICE: N [G]', 0DH, 0AH, '$' ; 交警模式4
DATA ENDS

STACK SEGMENT STACK
    STP     DW  256 DUP(?)
    LEN     EQU $-STP
STACK ENDS

CODE SEGMENT 'code'

      ASSUME CS:CODE, DS:DATA, SS:STACK
      
START:
    MOV AX,DATA
    MOV DS,AX
    MOV ES,AX        
    
     ; 初始化堆栈
    MOV AX, STACK
    MOV SS, AX
    MOV SP, 256
    
    CALL INIT_ALL_8255
    CALL INIT_8253A
    CALL INIT_8259A_INT20H
    CALL INIT_8251A
    
    ;                        LCD
    CALL INIT    
    CALL DISPLAY_CHINESE   
    CALL DISPLAY_NAME   
    CALL DISPLAY_STUDENT_ID
       
    ;                      红绿灯
    ; 初始化交通灯状态
    MOV TRAFFIC_STATE, 0
    MOV COUNTDOWN_E_W, 55
    MOV COUNTDOWN_N_S, 60
    MOV TIMER_COUNTER, 100
    
    ; 初始化按钮状态
    MOV BUTTON_STATE, 0FFH
    MOV BUTTON_DEBOUNCE, 0
    MOV BUTTON_FLAG, 0
    MOV POLICE_MODE, 0
    MOV POLICE_DIR, 0
    ; 设置初始状态：状态0
    CALL SET_STATE_0
    CALL SAVE_STATE_TO_RAM      ; 将初始的状态0数据写入RAM [cite: 430]
    LEA SI, MSG_ST0             ; 指向状态0的字符串 [cite: 288]
    CALL SEND_STRING            ; 立即通过串口发送到虚拟终端 [cite: 453]
    MOV UART_SEND_FLAG, 0       ; 清除发送标志位
    MOV RAM_SAVE_REQ, 0
    STI     ; 开启中断
    
;                            主循环
MAIN_LOOP:
    ; 检查 RAM 写请求
    CMP RAM_SAVE_REQ, 1
    JNE NO_RAM_SAVE
    CALL SAVE_STATE_TO_RAM
    MOV RAM_SAVE_REQ, 0

NO_RAM_SAVE:
    ; 检查串口发送请求 (由状态切换触发)
    CMP UART_SEND_FLAG, 1    ; 检查标志位
    JNE NO_UART_SEND
    CALL UPDATE_SERIAL_STATUS ; 内部会发送字符串并清零 UART_SEND_FLAG
NO_UART_SEND:

    ; 检查按钮
    CALL CHECK_BUTTONS
    
    ; 显示交通灯
    CALL DISPLAY_TRAFFIC_LIGHTS
    ; 显示倒计时 (数码管动态扫描)
    CALL DISPLAY_COUNTDOWN
    ; 短暂延时
    MOV CX, 10000
DELAY_LOOP:
    LOOP DELAY_LOOP
    
    JMP MAIN_LOOP

; 初始化所有8255芯片
INIT_ALL_8255 PROC NEAR
    ; 8255A-1: 基本输出模式
    OUT_A8255_ A8255_1CTRL, 10000000B 
    
    ; 8255A-2: 东西方向
    ; A口: 东方向红绿灯输出 (PA0-2)
    ; B口: 西方向红绿灯输出 (PB0-2)
    ; C口: 数码管段码输出 (PC0-7)
    OUT_A8255_ A8255_2CTRL, 10000000B  ; A,B,C口都设为输出
    
    ; 8255A-3: 南北方向
    ; A口: 南方向红绿灯输出 (PA0-2)
    ; B口: 北方向红绿灯输出 (PB0-2)
    ; C口: 数码管段码输出 (PC0-7)
    OUT_A8255_ A8255_3CTRL, 10000000B  ; A,B,C口都设为输出
    
    ; 8255A-4: 
    ; A口: 东西数码管位选输出 (PA0-PA1) - 模式0输出
    ; B口: 南北数码管位选输出 (PB0-PB1) - 模式0输出
    ; C口: 高四位输出，低四位输入 (按钮)
    OUT_A8255_ A8255_4CTRL, 10001001B  ; A口输出,B口输出,C口高4位输出,低4位输入
   
      ; 初始化端口状态
    ; 数码管位选关闭
    MOV DX, A8255_4A
    MOV AL, 0
    OUT DX, AL
    
    MOV DX, A8255_4B
    MOV AL, 0
    OUT DX, AL
    
    ; 数码管段码全灭
    MOV DX, A8255_2C
    MOV AL, 0
    OUT DX, AL
    
    MOV DX, A8255_3C
    MOV AL, 0
    OUT DX, AL
    
    RET
INIT_ALL_8255 ENDP

INIT_UART:
    MOV AL, 00H          ; 确保复位
    OUT UART_CTRL, AL
    OUT UART_CTRL, AL
    OUT UART_CTRL, AL
    MOV AL, 40H          ; 内部复位命令
    OUT UART_CTRL, AL
    
    MOV AL, 0CEH         ; 模式字: 16倍频, 8位数据, 无校验, 2停止位
    OUT UART_CTRL, AL
    MOV AL, 15H          ; 控制字: 允许发送(TXEN), 允许接收(RXEN), 清除错误
    OUT UART_CTRL, AL

;8253A 定时器初始化 (10ms中断)
INIT_8253A PROC NEAR
    PUSH AX
    PUSH DX
    
    ;写入控制字：计数器0，方式3（方波发生器），读写双字节，二进制
    MOV AL, 00110110B    ; 00-计数器0, 11-先低后高字节, 011-方式3, 0-二进制
    MOV DX, CTRL_8253
    OUT DX, AL
    
    ;  写入计数值 10000 (10ms中断)
    MOV AX, 10000        ; 1MHz / 10000 = 100Hz (10ms)
    MOV DX, CNT0_8253
    OUT DX, AL          ; 先写低字节
    MOV AL, AH
    OUT DX, AL          ; 再写高字节
    
    ; 8253 通道 2 初始化 (产生波特率时钟)
    MOV AL, 0B6H         ; 10110110B: 通道2, 先读写低字节后高字节, 方式3, 二进制
    OUT CTRL_8253, AL
    
    
    POP DX
    POP AX
    RET
INIT_8253A ENDP

; 8259A 中断控制器和中断向量设置 (IRQ0 -> 20H)
INIT_8259A_INT20H PROC NEAR
    PUSH AX
    PUSH DS
    PUSH BX
    
     ; 初始化8259A
    ; ICW1
    MOV AL, 00010011B
    MOV DX, ICW1_PORT
    OUT DX, AL
    
    ; ICW2
    MOV AL, 00100000B
    MOV DX, ICW2_OCW2_PORT
    OUT DX, AL
    
    ; ICW4
    MOV AL, 00000001B
    OUT DX, AL
    
    ; OCW1: 开启IRQ0
    MOV AL, 11111110B
    MOV DX, OCW1_PORT
    OUT DX, AL
    
    ; 保存原始中断向量
    CLI
    XOR AX, AX
    MOV ES, AX
    MOV BX, 20H * 4
    
    MOV AX, ES:[BX]
    MOV OLD_INT_20_OFFSET, AX
    MOV AX, ES:[BX+2]
    MOV OLD_INT_20_SEGMENT, AX
    
    ; 设置新的中断向量
    MOV WORD PTR ES:[BX], OFFSET TIMER_ISR
    MOV WORD PTR ES:[BX+2], CS
    STI                 ; 开中断
    
    POP BX
    POP DS
    POP AX
    RET
INIT_8259A_INT20H ENDP

; 初始化8251A
INIT_8251A PROC NEAR
MOV DX, UART_CTRL
    ; 鲁棒性复位序列
    XOR AL, AL
    OUT DX, AL
    OUT DX, AL
    OUT DX, AL
    MOV AL, 40H        ; 内部复位
    OUT DX, AL
    
    ; 模式设置 (16分频, 8位数据, 1停止位)
    MOV AL, 0CEH       ; 153.6k / 16 = 9600 波特率
    OUT DX, AL
    
    ; 控制设置 (TXEN=1, RXEN=1, 错误重置)
    MOV AL, 37H        ; 必须确保 TXEN(D0)=1 硬件才会开始发送
    OUT DX, AL
    RET
INIT_8251A ENDP

;                                  LCD
; LCD初始化子程序
INIT PROC NEAR
    PUSH AX
    PUSH DX
    
    ; LCD复位时序
    MOV AL,00000001B
    MOV DX,A8255_1B
    OUT DX,AL
    NOP
    MOV AL,RESET
    MOV DX,A8255_1A
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,A8255_1B
    OUT DX,AL
    MOV AL,00000001B
    MOV DX,A8255_1B
    OUT DX,AL
    NOP

    ; 开显示
    MOV AL,DISP_ON
    MOV DX,A8255_1A
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,A8255_1B
    OUT DX,AL
    MOV AL,00000001B
    MOV DX,A8255_1B
    OUT DX,AL
    NOP

    ; 地址设置
    MOV AL,ADCA
    INC AL
    MOV DX,A8255_1A
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,A8255_1B
    OUT DX,AL
    MOV AL,00000001B
    MOV DX,A8255_1B
    OUT DX,AL
    NOP

    ; 全屏显示清屏
    MOV AL,DISP_ALL
    MOV DX,A8255_1A
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,A8255_1B
    OUT DX,AL
    MOV AL,00000001B
    MOV DX,A8255_1B
    OUT DX,AL
    NOP

    ; 正常显示模式
    MOV AL,DISP_NOR
    MOV DX,A8255_1A
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,A8255_1B
    OUT DX,AL
    
    POP DX
    POP AX
    RET
INIT ENDP

; 16x16汉字显示子程序 (DISPCHN)
DISPCHN PROC NEAR
    PUSH CX
    PUSH DX
    PUSH AX
    PUSH DI
    PUSH SI
    
    MOV DI,BX          ; 保存坐标

    ; 设置列地址（高位/低位）逻辑
    MOV CL,4
    SHL BL,CL
    MOV AL,BL
    AND BL, 0FH
    MOV CL,4
    SHR AL,CL
    ADD AL,COLHIGH
    ADD BL,COLLOW
    MOV BH,AL
    MOV AL,00000001B
    MOV DX,PORTB
    OUT DX,AL
    NOP
    MOV AL,BH          ; 输出列地址高位
    MOV DX,PORTA
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,PORTB
    OUT DX,AL
    MOV AL,00000001B
    MOV DX,PORTB
    OUT DX,AL
    NOP

    MOV AL,BL          ; 输出列地址低位
    MOV DX,PORTA
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,PORTB
    OUT DX,AL

    ; 设置页地址（上半页 - Page N）
    MOV BX,DI
    MOV BL,BH
    SHL BL,1
    ADD BL,PAGE0
    MOV AL,00000001B
    MOV DX,PORTB
    OUT DX,AL
    NOP
    MOV AL,BL          ; 输出页地址
    MOV DX,PORTA
    OUT DX,AL
    NOP
    MOV AL,00000000B
    MOV DX,PORTB
    OUT DX,AL

    ; 输出上半部分字模（16字节）
    MOV CX,16
HIGHE:
    MOV AL,00000011B   ; 数据写入使能
    MOV DX,PORTB
    OUT DX,AL
    MOV AL,[SI]        ; 取字模数据
    MOV DX,PORTA
    OUT DX,AL
    
    INC SI             
    MOV AL,00000010B   ; 数据写入禁用
    MOV DX,PORTB
    OUT DX,AL
    
    LOOP HIGHE

    ; 设置页地址（下半页 - Page N+1）
    MOV BX,DI
    MOV BL,BH
    SHL BL,1
    ADD BL,PAGE0
    INC BL             ; P_N+1
    MOV AL,00000001B
    MOV DX,PORTB
    OUT DX,AL
    NOP
    MOV AL,BL          ; 输出页地址
    MOV DX,PORTA
    OUT DX,AL

    MOV AL,00000000B
    MOV DX,PORTB
    OUT DX,AL

    ; 重新设置列地址（高位+低位） - 确保对齐
    MOV BX,DI
    MOV CL,4
    SHL BL,CL
    MOV AL,BL
    AND BL,0FH
    MOV CL,4
    SHR AL,CL
    ADD AL,COLHIGH
    ADD BL,COLLOW
    MOV BH,AL
    
    ; 输出列地址高位
    MOV AL,00000001B
    MOV DX,PORTB
    OUT DX,AL
    NOP
    MOV AL,BH          
    MOV DX,PORTA
    OUT DX,AL
    
    MOV AL,00000000B
    MOV DX,PORTB
    OUT DX,AL
    MOV AL,00000001B
    MOV DX,PORTB
    OUT DX,AL
    NOP
    
    ; 输出列地址低位
    MOV AL,BL          
    MOV DX,PORTA
    OUT DX,AL
    
    MOV AL,00000000B
    MOV DX,PORTB
    OUT DX,AL

    ; 输出下半部分字模（16字节）
    POP SI             ; 恢复字模首地址 (SI -> 0)
    ADD SI, 10H        ; SI -> 16 (字模的第17字节)
    
    MOV CX,16
HIGHE2:
    MOV AL,00000011B   ; 数据写入使能
    MOV DX,PORTB
    OUT DX,AL
    MOV AL,[SI]        ; 取字模数据
    MOV DX,PORTA
    OUT DX,AL
    
    INC SI
    MOV AL,00000010B   ; 数据写入禁用
    MOV DX,PORTB
    OUT DX,AL
    
    LOOP HIGHE2

    ; 更新列坐标（下一个汉字位置）
    MOV AL,X
    ADD AL,17
    MOV X,AL
    
    POP DI
    POP AX
    POP DX
    POP CX
    RET
DISPCHN ENDP

; 8x16半角字符（数字/字母）显示子程序 (FULLCHA)
; 单字节操作
FULLCHA PROC NEAR
    PUSH SI
    PUSH DI
    PUSH CX
    PUSH BX
    PUSH AX
    PUSH BP
    
    MOV BX,BP 
    
    ; 1. Char 1 Upper (8 bytes)
    MOV CL,8
TLOP1:
    MOV AL,[SI]
    MOV [BX],AL
    INC SI
    INC BX
    LOOP TLOP1 
    
    ; 2. Char 2 Upper (8 bytes)
    MOV CL,8
TLOP2:
    MOV AL,[DI]
    MOV [BX],AL
    INC DI
    INC BX
    LOOP TLOP2 
    
    ; 3. Char 1 Lower (8 bytes)
    MOV CL,8
TLOP3:
    MOV AL,[SI]
    MOV [BX],AL
    INC SI
    INC BX
    LOOP TLOP3 

    ; 4. Char 2 Lower (8 bytes)
    MOV CL,8
TLOP4:
    MOV AL,[DI]
    MOV [BX],AL
    INC DI
    INC BX
    LOOP TLOP4 

    ; 恢复寄存器
    POP BP
    POP AX
    POP BX
    POP CX
    POP DI
    POP SI
    
    MOV SI,BP 
    CALL DISPCHN
    RET
FULLCHA ENDP

; 显示中文信息
DISPLAY_CHINESE PROC NEAR
    PUSH AX
    PUSH BX
    PUSH SI
    
    ; 第一行：你的学校学院
    MOV BL,0
    MOV BH,0
    MOV X,BL
    MOV Y,BH
    
    LEA SI,CNI
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CDE
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CXUE1
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CXIAO
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CXUE
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CYUAN
    CALL DISPCHN
    
    ; 第二行：微机系统课程设计
    MOV BL,0
    MOV BH,1
    MOV X,BL
    MOV Y,BH
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CWEI
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CJI
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CXI
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CTONG
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CKE
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CCHENG
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CSHE
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CJII
    CALL DISPCHN
    
    POP SI
    POP BX
    POP AX
    RET
DISPLAY_CHINESE ENDP

; 显示姓名
DISPLAY_NAME PROC NEAR
    PUSH BX
    PUSH SI
    
    MOV BL,0
    MOV BH,2
    MOV X,BL
    MOV Y,BH
    
    LEA SI,CZHANG      
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CSAN 
    CALL DISPCHN
    
    MOV BL,X
    MOV BH,Y
    LEA SI,CKONG      
    CALL DISPCHN
    
    POP SI
    POP BX
    RET
DISPLAY_NAME ENDP

; 显示学号 (使用 X/Y 坐标)
DISPLAY_STUDENT_ID PROC NEAR
    PUSH BX
    PUSH SI
    PUSH DI
    PUSH BP
    
    ; 初始化起始坐标
    MOV BL,0
    MOV BH,3
    MOV X,BL ; 初始化 X=0
    MOV Y,BH ; 初始化 Y=3
    
    ; 显示 '20' (使用 X=0, Y=3)
    MOV BL,X ; 使用当前 X 坐标
    MOV BH,Y
    LEA SI,C2 
    LEA DI,C0 
    LEA BP,TEMP
    CALL FULLCHA ; X 更新为 17
    
    ; 显示 '23' (使用 X=17, Y=3)
    MOV BL,X ; 使用当前 X 坐标
    MOV BH,Y
    LEA SI,C2 
    LEA DI,C3 
    LEA BP,TEMP
    CALL FULLCHA ; X 更新为 34
    
    ; 显示 '30' (使用 X=34, Y=3)
    MOV BL,X 
    MOV BH,Y
    LEA SI,C3 
    LEA DI,C0 
    LEA BP,TEMP
    CALL FULLCHA ; X 更新为 51
    
    ; 显示 '01' (使用 X=51, Y=3)
    MOV BL,X 
    MOV BH,Y
    LEA SI,C0 
    LEA DI,C1 
    LEA BP,TEMP
    CALL FULLCHA ; X 更新为 68
    
    ; 显示 '31' (使用 X=68, Y=3)
    MOV BL,X 
    MOV BH,Y
    LEA SI,C3 
    LEA DI,C1 
    LEA BP,TEMP
    CALL FULLCHA ; X 更新为 85
    
    ; 显示 '7[空白]' (使用 X=85, Y=3)
    MOV BL,X 
    MOV BH,Y
    LEA SI,C7 
    LEA DI,C10 
    LEA BP,TEMP
    CALL FULLCHA ; X 更新为 102
    
    POP BP
    POP DI
    POP SI
    POP BX
    RET
DISPLAY_STUDENT_ID ENDP

;                            红绿灯
; 设置初始状态0
SET_STATE_0 PROC NEAR
    PUSH AX
    PUSH DX
    
    ; 设置状态变量
    MOV TRAFFIC_STATE, 0
    MOV COUNTDOWN_E_W, 55
    MOV COUNTDOWN_N_S, 60
    
; 设置交通灯：南北红灯，东西绿灯

    ; 东西 8255_2: 东绿(PA), 西绿(PB)
    OUT_A8255_ A8255_2A, EAST_GREEN
    OUT_A8255_ A8255_2B, WEST_GREEN
    ; 南北 8255_3: 南红(PA), 北红(PB)
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_RED
    
    POP DX
    POP AX
    RET
SET_STATE_0 ENDP

; 显示交通灯
DISPLAY_TRAFFIC_LIGHTS PROC NEAR
    PUSH AX
    PUSH DX
    
    ; 检查是否为交警模式
    CMP POLICE_MODE, 1
    JE DISPLAY_POLICE_MODE
    
    ; 正常模式：根据TRAFFIC_STATE显示
    MOV AL, TRAFFIC_STATE
    CMP AL, 0
    JE SHOW_STATE_0
    CMP AL, 1
    JE SHOW_STATE_1
    CMP AL, 2
    JE SHOW_STATE_2
    CMP AL, 3
    JE SHOW_STATE_3
    JMP DISPLAY_EXIT

; 状态0：东西绿(55s)，南北红(60s)
SHOW_STATE_0:
    ; 东西 8255_2: 东绿(PA), 西绿(PB)
    OUT_A8255_ A8255_2A, EAST_GREEN
    OUT_A8255_ A8255_2B, WEST_GREEN
    ; 南北 8255_3: 南红(PA), 北红(PB)
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_RED
    JMP DISPLAY_EXIT

; 状态1：东西黄(5s)，南北红(继续倒计时)
SHOW_STATE_1:
    OUT_A8255_ A8255_2A, EAST_YELLOW
    OUT_A8255_ A8255_2B, WEST_YELLOW
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_RED
    JMP DISPLAY_EXIT

SHOW_STATE_2:  ; 状态2: 南北绿灯，东西红灯
    ; 南北：南绿灯，北红灯
    OUT_A8255_ A8255_3A, SOUTH_GREEN
    OUT_A8255_ A8255_3B, NORTH_GREEN
    ; 东西红灯
    OUT_A8255_ A8255_2A, EAST_RED
    OUT_A8255_ A8255_2B, WEST_RED
    JMP DISPLAY_EXIT

SHOW_STATE_3:  ; 状态3: 南北黄灯，东西红灯
    ; 南北：南黄灯，北红灯
    OUT_A8255_ A8255_3A, SOUTH_YELLOW
    OUT_A8255_ A8255_3B, NORTH_YELLOW
    ; 东西红灯
    OUT_A8255_ A8255_2A, EAST_RED
    OUT_A8255_ A8255_2B, WEST_RED
    JMP DISPLAY_EXIT

DISPLAY_POLICE_MODE:
    ; 交警模式：根据POLICE_DIR显示
    MOV AL, POLICE_DIR
    CMP AL, 1
    JE POLICE_EAST
    CMP AL, 2
    JE POLICE_WEST
    CMP AL, 3
    JE POLICE_SOUTH
    CMP AL, 4
    JE POLICE_NORTH
    ; 默认全红
    JMP SHOW_ALL_RED

POLICE_EAST:  ; 东绿灯亮，其余红灯
    ; 南北红灯
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_RED
    
    ; 东西：东绿灯，西红灯
    OUT_A8255_ A8255_2A, EAST_GREEN
    OUT_A8255_ A8255_2B, WEST_RED
    JMP DISPLAY_EXIT

POLICE_WEST:  ; 西绿灯亮，其余红灯
    ; 南北红灯
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_RED
    
    ; 东西：东红灯，西绿灯
    OUT_A8255_ A8255_2A, EAST_RED
    OUT_A8255_ A8255_2B, WEST_GREEN
    JMP DISPLAY_EXIT

POLICE_SOUTH:  ; 南绿灯亮，其余红灯
    ; 南北：南绿灯，北红灯
    OUT_A8255_ A8255_3A, SOUTH_GREEN
    OUT_A8255_ A8255_3B, NORTH_RED
    
    ; 东西红灯
    OUT_A8255_ A8255_2A, EAST_RED
    OUT_A8255_ A8255_2B, WEST_RED
    JMP DISPLAY_EXIT

POLICE_NORTH:  ; 北绿灯亮，其余红灯
    ; 南北：南红灯，北绿灯
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_GREEN
    
    ; 东西红灯
    OUT_A8255_ A8255_2A, EAST_RED
    OUT_A8255_ A8255_2B, WEST_RED
    JMP DISPLAY_EXIT

SHOW_ALL_RED:  ; 全红状态
    ; 南北红灯
    OUT_A8255_ A8255_3A, SOUTH_RED
    OUT_A8255_ A8255_3B, NORTH_RED
    
    ; 东西红灯
    OUT_A8255_ A8255_2A, EAST_RED
    OUT_A8255_ A8255_2B, WEST_RED

DISPLAY_EXIT:
    POP DX
    POP AX
    RET
DISPLAY_TRAFFIC_LIGHTS ENDP


; 检查按钮
CHECK_BUTTONS PROC NEAR
    PUSH AX
    PUSH BX

    ; 保存旧状态
    MOV AL, POLICE_MODE
    MOV OLD_POLICE_MODE, AL
    MOV AL, POLICE_DIR
    MOV OLD_POLICE_DIR, AL

    ; 读取按钮（PC0-PC3，低有效）
    MOV DX, A8255_4C
    IN  AL, DX
    AND AL, 00001111B

    ; 默认：无交警
    MOV POLICE_MODE, 0
    MOV POLICE_DIR,  0

    ; 独立判断
    TEST AL, 00000001B
    JNZ CHK_WEST
    MOV POLICE_MODE, 1
    MOV POLICE_DIR,  1
    JMP CHECK_DIFF

CHK_WEST:
    TEST AL, 00000010B
    JNZ CHK_SOUTH
    MOV POLICE_MODE, 1
    MOV POLICE_DIR,  2
    JMP CHECK_DIFF

CHK_SOUTH:
    TEST AL, 00000100B
    JNZ CHK_NORTH
    MOV POLICE_MODE, 1
    MOV POLICE_DIR,  3
    JMP CHECK_DIFF

CHK_NORTH:
    TEST AL, 00001000B
    JNZ CHECK_DIFF
    MOV POLICE_MODE, 1
    MOV POLICE_DIR,  4

CHECK_DIFF:
    ; 比较“模式或方向”是否变化 
    MOV AL, POLICE_MODE
    CMP AL, OLD_POLICE_MODE
    JNE TRIGGER_UART_BTN

    MOV AL, POLICE_DIR
    CMP AL, OLD_POLICE_DIR
    JE  EXIT

TRIGGER_UART_BTN:
    MOV UART_SEND_FLAG, 1    ; 只有手动模式或方向变了才触发一次发送
    CALL SAVE_STATE_TO_RAM   ; 

EXIT:
    POP BX
    POP AX
    RET
CHECK_BUTTONS ENDP

; 数码管显示
DISPLAY_COUNTDOWN PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV BX, OFFSET SEG_TABLE 

    ; 交警模式处理
    CMP POLICE_MODE, 1 
    JE SHOW_88_FIXED 

    ; 正常模式：分步扫描
    ; 彻底关掉所有显示（消隐），防止余晖和片段模糊
    MOV AL, 0 
    OUT A8255_4A, AL 
    OUT A8255_4B, AL

    ; 根据 SCAN_BIT 决定当前扫描哪一位
    CMP SCAN_BIT, 0 
    JE SHOW_UNITS_NOW

SHOW_TENS_NOW:
    ; 先送十位段码
    MOV AL, EW_TENS 
    XLAT 
    OUT A8255_2C, AL 
    MOV AL, NS_TENS 
    XLAT 
    OUT A8255_3C, AL 

    ; 开启十位位选 (PA0, PB0)
    MOV AL, DIGIT_TENS_SELECT 
    OUT A8255_4A, AL
    MOV AL, DIGIT_TENS_SELECT_NS 
    OUT A8255_4B, AL

    MOV SCAN_BIT, 0 ; 下次扫个位
    JMP SCAN_DELAY

SHOW_UNITS_NOW:
    ; 先送个位段码
    MOV AL, EW_UNITS 
    XLAT 
    OUT A8255_2C, AL 
    MOV AL, NS_UNITS 
    XLAT 
    OUT A8255_3C, AL 

    ; 开启个位位选 (PA1, PB1)
    MOV AL, DIGIT_UNITS_SELECT 
    OUT A8255_4A, AL 
    MOV AL, DIGIT_UNITS_SELECT_NS 
    OUT A8255_4B, AL 

    MOV SCAN_BIT, 1 ; 下次扫十位 

SCAN_DELAY:
    MOV CX, 250    ; 增加延迟数值，确保段码有足够时间点亮
D_LP:
    LOOP D_LP

    POP DX
    POP CX
    POP BX
    POP AX
    RET

SHOW_88_FIXED:
    MOV AL, SEG_TABLE[8] 
    OUT A8255_2C, AL 
    OUT A8255_3C, AL 
    MOV AL, 03H ; 同时打开PA0,PA1,PB0,PB1 
    OUT A8255_4A, AL
    OUT A8255_4B, AL
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DISPLAY_COUNTDOWN ENDP

; 定时中断服务程序：处理 1 秒倒计时与状态切换

TIMER_ISR PROC FAR
    PUSH AX
    PUSH BX
    PUSH DS

    MOV AX, DATA
    MOV DS, AX
; 数码管动态扫描逻辑 (10ms 触发一次)
    ; 每次进入中断都切换显示：十位 -> 个位 -> 十位
    XOR SCAN_BIT, 1          ; 切换标志位 
    CMP SCAN_BIT, 0
    JE SHOW_TENS             ; 如果是0，显示十位

SHOW_UNITS:
    ; 显示个位
    ; 东西方向
    OUT_A8255_ A8255_4A, DIGIT_UNITS_SELECT    ; 位选个位
    MOV AL, EW_UNITS                           ; 取缓存的个位数值
    LEA BX, SEG_TABLE
    XLAT                                       ; 查表获取段码 
    OUT_A8255_ A8255_2C, AL                    ; 输出段码

    ; 南北方向
    OUT_A8255_ A8255_4B, DIGIT_UNITS_SELECT_NS ; 位选个位 
    MOV AL, NS_UNITS                           ; 取缓存
    XLAT
    OUT_A8255_ A8255_3C, AL                    ; 输出段码 
    JMP SCAN_DONE                              ; 跳转到扫描结束标号

SHOW_TENS:
    ; 显示十位
    ; 东西方向
    OUT_A8255_ A8255_4A, DIGIT_TENS_SELECT     ; 位选十位 
    MOV AL, EW_TENS                            ; 取缓存的十位数值 
    LEA BX, SEG_TABLE
    XLAT
    OUT_A8255_ A8255_2C, AL

    ; 南北方向
    OUT_A8255_ A8255_4B, DIGIT_TENS_SELECT_NS  ; 位选十位
    MOV AL, NS_TENS                            ; 取缓存 
    XLAT
    OUT_A8255_ A8255_3C, AL

SCAN_DONE:   ; 
    ; 交警模式处理
    CMP POLICE_MODE, 1
    JE SEND_EOI         ; 交警模式下暂停所有倒计时逻辑

    ; 10ms 计数分频
    DEC TIMER_COUNTER
    JNZ SEND_EOI
    ; 1 秒时间到
    MOV TIMER_COUNTER, 100

    ; 递减两个方向的倒计时寄存器
    DEC COUNTDOWN_E_W 
    DEC COUNTDOWN_N_S 

    ; 预计算数码管显示缓存（避免显示冲突）
    ; 东西方向
    MOV AL, COUNTDOWN_E_W 
    MOV AH, 0
    MOV BL, 10
    DIV BL
    MOV EW_TENS, AL 
    MOV EW_UNITS, AH 

    ; 南北方向
    MOV AL, COUNTDOWN_N_S 
    MOV AH, 0
    MOV BL, 10
    DIV BL
    MOV NS_TENS, AL 
    MOV NS_UNITS, AH 
    
    ; 状态机逻辑判定
    MOV AL, TRAFFIC_STATE 
    CMP AL, 0
    JE CHK_STATE_0
    CMP AL, 1
    JE CHK_STATE_1
    CMP AL, 2
    JE CHK_STATE_2
    CMP AL, 3
    JE CHK_STATE_3
    JMP SEND_EOI

CHK_STATE_0: ; 东西绿(55->0)，南北红(60->5)
    CMP COUNTDOWN_E_W, 0
    JNE SEND_EOI        ; 东西绿灯没结束，继续
    MOV TRAFFIC_STATE, 1 
    MOV COUNTDOWN_E_W, 5  ; 切换到东西黄灯 5s
    MOV UART_SEND_FLAG, 1
    MOV RAM_SAVE_REQ, 1
    JMP SEND_EOI

CHK_STATE_1: ; 东西黄(5->0)，南北红(5->0)
    CMP COUNTDOWN_E_W, 0
    JNE SEND_EOI
    MOV TRAFFIC_STATE, 2 
    MOV COUNTDOWN_N_S, 55 ; 南北绿灯开始 55s
    MOV COUNTDOWN_E_W, 60 ; 东西红灯开始 60s
    MOV UART_SEND_FLAG, 1
    MOV RAM_SAVE_REQ, 1
    JMP SEND_EOI

CHK_STATE_2: ; 南北绿(55->0)，东西红(60->5)
    CMP COUNTDOWN_N_S, 0
    JNE SEND_EOI
    MOV TRAFFIC_STATE, 3
    MOV COUNTDOWN_N_S, 5  ; 切换到南北黄灯 5s
    MOV UART_SEND_FLAG, 1
    MOV RAM_SAVE_REQ, 1
    JMP SEND_EOI

CHK_STATE_3: ; 南北黄(5->0)，东西红(5->0)
    CMP COUNTDOWN_N_S, 0
    JNE SEND_EOI
    MOV TRAFFIC_STATE, 0 
    MOV COUNTDOWN_E_W, 55 ; 东西绿灯重新开始 55s
    MOV COUNTDOWN_N_S, 60 ; 南北红灯重新开始 60s
    MOV UART_SEND_FLAG, 1
    MOV RAM_SAVE_REQ, 1
    JMP SEND_EOI

SEND_EOI:
    MOV AL, 20H 
    OUT PIC_CMD_PORT, AL 
    POP DS
    POP BX
    POP AX
    IRET
TIMER_ISR ENDP
;                  记录状态到 RAM
; 每条记录 5 字节：[0]状态 [1]东西倒计时 [2]南北倒计时 [3]模式 [4]0FFH
SAVE_STATE_TO_RAM PROC NEAR
    PUSH AX
    PUSH BX
    PUSH ES
    PUSH SI

    CLI

    MOV AX, RAM_BASE_ADDR    
    MOV ES, AX

    ; 获取当前逻辑写指针
    MOV BX, RAM_WRITE_PTR

    ; 边界检查：6264 RAM 为 8KB (1FFFH)
    ; 由于硬件 A1 连接 A0，物理上每存一个字节要占 2 个字节宽度
    ; 5字节记录物理占 10 字节，BX 最大值需限制在 0FF0H 以内
    CMP BX, 0FF0H            
    JA  SAVE_EXIT

    ; 计算物理偏移 SI = BX * 2 (关键：对应硬件 A1-A13 连线)
    MOV SI, BX
    SHL SI, 1               ; 逻辑地址 0 对应物理 A1=0, 逻辑 1 对应物理 A1=1 (即偏移2)

    ; 顺序写入记录 
    ; 每次写入后 SI 加 2，确保数据存入 RAM 的连续地址单元（A0-A12）
    MOV AL, TRAFFIC_STATE
    MOV ES:[SI], AL
    ADD SI, 2               ; 物理步进 2
    MOV AL, COUNTDOWN_E_W
    MOV ES:[SI], AL
    ADD SI, 2
    MOV AL, COUNTDOWN_N_S
    MOV ES:[SI], AL
    ADD SI, 2
    MOV AL, POLICE_MODE
    MOV ES:[SI], AL
    ADD SI, 2
    MOV AL, 0FFH             ; 结束标志
    MOV ES:[SI], AL

    ; 更新逻辑写指针：每条记录增加 5 个逻辑单位
    ADD BX, 5
    MOV RAM_WRITE_PTR, BX
    INC LOG_COUNT

SAVE_EXIT:
    STI
    POP SI
    POP ES
    POP BX
    POP AX
    RET
SAVE_STATE_TO_RAM ENDP



; 发送单个字符
SEND_CHAR PROC NEAR
    PUSH AX
TX_WAIT:
    IN AL, UART_CTRL     ; 读取状态寄存器
    TEST AL, 01H         ; 检查 TXRDY 位 (D0)
    JZ TX_WAIT           ; 忙则等待
    POP AX
    OUT UART_DATA, AL    ; 将数据送入发送缓冲区
    RET
SEND_CHAR ENDP

;                        发送字符串
SEND_STRING PROC NEAR
    ; SI 必须预先指向字符串首地址
NEXT_CH:
    MOV AL, [SI]
    CMP AL, '$'
    JE  STR_DONE
    CALL SEND_CHAR
    INC SI
    JMP NEXT_CH
STR_DONE:
    RET
SEND_STRING ENDP

;                    根据当前状态发送串口消息
UPDATE_SERIAL_STATUS PROC NEAR
    PUSH AX
    PUSH SI

    ; 检查交警模式 (POLICE_MODE = 1)
    MOV AL, POLICE_MODE 
    CMP AL, 1           ; 检查是否处于交警模式
    JNE NORMAL_FLOW     ; 如果不是，跳转到正常红绿灯流转逻辑

    ; 交警模式下，根据 POLICE_DIR 发送对应方向信息
    MOV AL, POLICE_DIR  ; 获取具体方向 (1-东, 2-西, 3-南, 4-北)
    CMP AL, 1
    JE  SEND_P1
    CMP AL, 2
    JE  SEND_P2
    CMP AL, 3
    JE  SEND_P3
    CMP AL, 4
    JE  SEND_P4
    JMP UART_EXIT       ; 无效方向则退出

SEND_P1: LEA SI, MSG_P1 
    JMP DO_SEND
SEND_P2: LEA SI, MSG_P2 
    JMP DO_SEND
SEND_P3: LEA SI, MSG_P3 
    JMP DO_SEND
SEND_P4: LEA SI, MSG_P4 
    JMP DO_SEND

    ; 正常交通灯状态 (0, 1, 2, 3)
NORMAL_FLOW:
    MOV AL, TRAFFIC_STATE 
    CMP AL, 0
    JE  SEND_0
    CMP AL, 1
    JE  SEND_1
    CMP AL, 2
    JE  SEND_2
    CMP AL, 3
    JE  SEND_3
    JMP UART_EXIT

SEND_0: LEA SI, MSG_ST0 
    JMP DO_SEND
SEND_1: LEA SI, MSG_ST1 
    JMP DO_SEND
SEND_2: LEA SI, MSG_ST2 
    JMP DO_SEND
SEND_3: LEA SI, MSG_ST3 

DO_SEND:
    CALL SEND_STRING    ; 调用字符串发送函数
    MOV UART_SEND_FLAG, 0 ; 发送完成后清零标志位，防止重复发送

UART_EXIT:
    POP SI
    POP AX
    RET
UPDATE_SERIAL_STATUS ENDP
CODE ENDS
END START