// Code your design here
module moore_1101(
  input clk,rst,datain,
  output reg dataout);
  
  parameter s0 = 3'b000,
   s1 = 3'b001,
   s2 = 3'b010,
   s3 = 3'b011,
   s4 = 3'b100;
  
  reg [4:0] current_state,next_state;
  
  always@(posedge clk or posedge rst)begin
    if(rst)
      current_state = s0;
    else
      current_state=next_state;
  end
  
  always@(*)begin
    dataout=0;
    
    case(current_state)
      
      s0: begin
        if(datain)
        next_state = s1;
        else
          next_state = s0;
      end
      
       s1: begin
        if(datain)
        next_state = s2;
        else
          next_state = s0;
      end
      
       s2: begin
         if(!datain)
        next_state = s3;
        else
          next_state = s1;
      end
      
       s3: begin
        if(datain)
        next_state = s4;
        else
          next_state = s0;
      end
      
       s4: begin
         if(datain)begin
         dataout = 1;
        next_state = s1;
           end 
         else begin
          next_state = s0;
      end
       end
         endcase
  end
endmodule