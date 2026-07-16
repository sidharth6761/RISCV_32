module alu(input [31:0]a,b,
            input [3:0]control_in,
            output reg zero,
            output reg [31:0] result);
            
            
            
always @(control_in or a or b )begin
    case(control_in)
        4'b0000: begin
           zero=0; 
           result= a&b;
        end
        4'b0001: begin
           zero=0;
           result=a|b;        
        end
        4'b0010: begin
           zero=0;
           result=a+b;
        end
        4'b0110: begin
          
           if(a==b)begin
                zero=1;
                result=4'b0000;
           end
           else begin
                zero=0;
                result= a-b;
           end
           
        end
     default: begin 
        zero=0;   
        result=4'b0000;
     end
    endcase
end  
            
 endmodule
