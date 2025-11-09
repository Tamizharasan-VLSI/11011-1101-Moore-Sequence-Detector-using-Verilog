
module tb;
  reg clk,rst,datain;
  wire dataout;
  integer i;
  
  moore_1101 dut(clk,rst,datain,dataout);
  
  always #5 clk =  ~clk;
  
  task reset_fsm;
  begin
    rst = 1;
    #10;
    rst = 0;
  end
  endtask

  task fixed_sequence;
    reg [6:0] pattern = 7'b1101101;
    begin
      for (i = 6; i >= 0; i = i - 1) begin
        @(posedge clk);
        datain = pattern[i];
      end
    end
  endtask

  
  task random_sequence;
    integer j;
    begin
      for (j = 0; j < 20; j = j + 1) begin
        @(posedge clk);
        datain = $random & 1; // generate 0 or 1
      end
    end
  endtask

 
  initial begin
   
    // Initialize
    clk = 0;

    // Apply reset
    reset_fsm();

    // Apply fixed input sequence
    fixed_sequence();

    // Apply random sequence
    reset_fsm();
    random_sequence();

    #50;
    $finish;
  end

endmodule