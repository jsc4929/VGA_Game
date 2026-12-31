module data_gen2(
   input clk,
   input active,
   input [9:0] H_count, V_count,
   input lb1, rb1, ub1, db1, lb2, rb2, ub2, db2,
   input shoot_1, 
   input shoot_2,
   input enable,
   input reset,
   output [14:0] addr,
   output reg [2:0] data,
   output reg wr
   );
   
   wire [7:0] x_count;wire [6:0] y_count;
   reg [7:0] x_aim_1;reg [6:0] y_aim_1;
   reg [7:0] x_aim_2;reg [6:0] y_aim_2;
   reg clk_i;reg [20:0] count;
   reg clk_1;reg [20:0] count_1; reg [1:0] count_2;
   reg clk_2; reg clk_3; reg clk_4; reg [2:0] start_cnt;
   reg [4:0] score_1;
   reg [4:0] score_2;
   reg [7:0] target1_x;
   reg [6:0] target1_y;
   reg [7:0] target2_x;
   reg [6:0] target2_y;
   reg [7:0] target3_x;
   reg [6:0] target3_y;
   reg [2:0] random;
   reg [2:0] random_t;
   reg [15:0] lcg_state = 16'hACE1;
   reg [1:0] gun_state_1;
   reg [1:0] gun_state_2;

	reg [5:0] bg_state;
	
   reg [7:0] cloud01;
   reg [7:0] cloud02;
   reg [7:0] cloud03;
   reg [7:0] cloud11;
   reg [7:0] cloud12;
   reg [7:0] cloud13;
   reg [7:0] cloud21;
   reg [7:0] cloud22;
   reg [7:0] cloud23;
   reg [7:0] cloud31;
   reg [7:0] cloud32;
   reg [7:0] cloud33;
   reg [7:0] cloud34;
   reg [7:0] cloud41;
   reg [7:0] cloud42;
   reg [7:0] cloud43;
   
   reg [7:0] grass1;reg [7:0] grass2;
   reg [7:0] grass3;reg [7:0] grass4;
   reg [7:0] grass5;reg [7:0] grass7;
   reg [7:0] grass6;reg [7:0] grass8;
   reg [7:0] grass9;reg [7:0] grass10;
   reg [7:0] grass11;reg [7:0] grass12;
   
	reg [6:0] star1;reg [6:0] star2;
	reg [6:0] star3;reg [6:0] star4;
	reg [6:0] star5;reg [6:0] star7;
	reg [6:0] star6;
	
   assign x_count = H_count - 10'd640;
   assign y_count = V_count / 3'd4 ;
   
   initial begin
      x_aim_1 <= 8'd80;      y_aim_1 <= 8'd15;
      x_aim_2 <= 8'd80;      y_aim_2 <= 8'd95;
      clk_i <= 1'b0;         count <= 21'd0;
      clk_i <= 1'b0;         count <= 21'd0;
      clk_1 <= 1'b0;         count_1 <= 1'b0;
      clk_2 <= 1'b0;         clk_3 <= 1'b0;
		clk_4 <= 1'b0;
      target1_x <= 8'd80;   target1_y <= 8'd60;
      target2_x <= 8'd40;   target2_y <= 8'd80;
      target3_x <= 8'd80;    target3_y <= 8'd20;
      random <= 0;         random_t <= 0;
		
    //cloud     
      cloud01 <= 8'd0;
      cloud02 <= 8'd5;
      cloud03 <= 8'd10;
      
      cloud11 <= 8'd20;
      cloud12 <= 8'd25;
      cloud13 <= 8'd30;

      cloud21 <= 8'd73;
      cloud22 <= 8'd78;
      cloud23 <= 8'd83;

      cloud31 <= 8'd103;
      cloud32 <= 8'd108;
      cloud33 <= 8'd113;
      cloud34 <= 8'd114;
      
      cloud41 <= 8'd132;
      cloud42 <= 8'd137;
      cloud43 <= 8'd142;
   
      grass1 <= 8'd14;
		grass2 <= 8'd39;
		grass3 <= 8'd51;
		grass4 <= 8'd63;
		grass5 <= 8'd74;
		grass6 <= 8'd77;
		grass7 <= 8'd87;
		grass8 <= 8'd96;
		grass9 <= 8'd104;
		grass10 <= 8'd112;
		grass11 <= 8'd127;
		grass12 <= 8'd146;
		
		star1 <= 7'd64;
		star2 <= 7'd33;
		star3 <= 7'd9;
		star4 <= 7'd50;
		star5 <= 7'd20;
		star6 <= 7'd55;
		star7 <= 7'd11;
		
		bg_state <= 6'd0;
		start_cnt <= 3'd0;
   end
   //clock for 
   always @ (posedge clk) begin
      if(count >= 21'd200000) begin
         clk_i <= ~clk_i;
         count <= 21'd0;
      end
      else begin
         count <= count + 1;
      end
   end
   //clock 1 Sec
   always @ (posedge clk) begin
      if(count_1 >= 21'd16500000) begin
         clk_1 <= ~clk_1;
         count_1 <= 21'd0;
      end
      else begin
         count_1 <= count_1 + 1;
      end
   end
  //clock2
	always @ (posedge clk_1) begin
			clk_2 <= ~clk_2;
			
	end
	//clk3 
	always @ (posedge clk_2) begin
			clk_3 <= ~clk_3;
			count_2 <= count_2 + 1;
	end
	//clk4
	always @ (posedge clk_3) begin
			clk_4 <= ~clk_4;
			
	end
	always @ (posedge clk_3) begin
			if (!enable) begin
			start_cnt <= 3'd0;
			end
			else if (start_cnt <= 3'd6) begin
				start_cnt <= start_cnt +1; 
			end
			else begin
				start_cnt <= start_cnt;
			end
	end
	
	//background
	always @ (posedge clk_4) begin
		if (!reset) begin
			bg_state <= 6'd0;
			end
		else if (!enable) begin
			bg_state <= 6'd0;
			end
		else begin
			bg_state <= bg_state +1;
		end
	end
	
   //RANDOM GENERATOR
   always @(posedge clk_1) begin
  if (!reset) begin
    lcg_state <= 16'hACE1; // Reset the LCG to the initial seed value
  end else begin
    lcg_state <= lcg_state * 9 + 7; // LCG update equation
    random <= lcg_state[2:0];
    random_t <= lcg_state[6:3]; 
  end
end

//act object cloud
always @ (posedge clk_3 or negedge reset) begin
   if(!reset) begin
      cloud01 <= 8'd0;
      cloud02 <= 8'd5;
      cloud03 <= 8'd10;
      cloud11 <= 8'd20;
      cloud12 <= 8'd25;
      cloud13 <= 8'd30;
      cloud21 <= 8'd73;
      cloud22 <= 8'd78;
      cloud23 <= 8'd83;
      cloud31 <= 8'd103;
      cloud32 <= 8'd108;
      cloud33 <= 8'd113;
      cloud34 <= 8'd118;   
      cloud41 <= 8'd132;
      cloud42 <= 8'd137;
      cloud43 <= 8'd142;
   end
   else begin
      if (cloud43 ==165) begin cloud43 <= 8'd0; end
      else if (cloud42 ==165) begin cloud42 <= 8'd0; end
      else if (cloud41 ==165) begin cloud41 <= 8'd0; end
      else if (cloud34 ==165) begin cloud34 <= 8'd0; end
      else if (cloud33 ==165) begin cloud33 <= 8'd0; end
      else if (cloud32 ==165) begin cloud32 <= 8'd0; end
      else if (cloud31 ==165) begin cloud31 <= 8'd0; end
      else if (cloud23 ==165) begin cloud23 <= 8'd0; end
      else if (cloud22 ==165) begin cloud22 <= 8'd0; end
      else if (cloud21 ==165) begin cloud21 <= 8'd0; end
      else if (cloud13 ==165) begin cloud13 <= 8'd0; end
      else if (cloud12 ==165) begin cloud12 <= 8'd0; end
      else if (cloud11 ==165) begin cloud11 <= 8'd0; end
      else if (cloud03 ==165) begin cloud03 <= 8'd0; end
      else if (cloud02 ==165) begin cloud02 <= 8'd0; end
      else if (cloud01 ==165) begin cloud01 <= 8'd0; end
      else begin
         cloud01 <= cloud01 + 1;
         cloud02 <= cloud02 + 1;
         cloud03 <= cloud03 + 1;      
         cloud11 <= cloud11 + 1;
         cloud12 <= cloud12 + 1;
         cloud13 <= cloud13 + 1;
         cloud21 <= cloud21 + 1;
         cloud22 <= cloud22 + 1;
         cloud23 <= cloud23 + 1;
         cloud31 <= cloud31 + 1;
         cloud32 <= cloud32 + 1;
         cloud33 <= cloud33 + 1;
         cloud34 <= cloud34 + 1;
         cloud41 <= cloud41 + 1;
         cloud42 <= cloud42 + 1;
         cloud43 <= cloud43 + 1;
      end
   end
end

//act object grass & star
always @ (posedge clk_3 or negedge reset) begin
	if(!reset) begin
		grass1 <= 8'd14;
		grass2 <= 8'd39;
		grass3 <= 8'd51;
		grass4 <= 8'd63;
		grass5 <= 8'd74;
		grass6 <= 8'd77;
		grass7 <= 8'd87;
		grass8 <= 8'd96;
		grass9 <= 8'd104;
		grass10 <= 8'd112;
		grass11 <= 8'd127;
		grass12 <= 8'd146;
		
		star1 <= 7'd64;
		star2 <= 7'd33;
		star3 <= 7'd9;
		star4 <= 7'd50;
		star5 <= 7'd20;
		star6 <= 7'd55;
		star7 <= 7'd11;
	end
	else begin
		if (count_2 == 1) begin
			grass1 <= 8'd14;
			grass2 <= 8'd39;
			grass3 <= 8'd51;
			grass4 <= 8'd63;
			grass5 <= 8'd74;
			grass6 <= 8'd77;
			grass7 <= 8'd87;
			grass8 <= 8'd96;
			grass9 <= 8'd104;
			grass10 <= 8'd112;
			grass11 <= 8'd127;
			grass12 <= 8'd146;
			
			star1 <= 7'd64;
		star2 <= 7'd33;
		star3 <= 7'd9;
		star4 <= 7'd50;
		star5 <= 7'd20;
		star6 <= 7'd55;
		star7 <= 7'd11;
		end else begin
			grass1 <= grass1 + 2;
			grass2 <= grass2 - 2;
			grass3 <= grass3 - 2;
			grass4 <= grass4 - 2;
			grass5 <= grass5 + 2;
			grass6 <= grass6 - 2;
			grass7 <= grass7 - 2;
			grass8 <= grass8 + 2;
			grass9 <= grass9 - 2;
			grass10 <= grass10 + 2;
			grass11 <= grass11 - 2;
			grass12 <= grass12 - 2;
			
			star1 <= star1 + 1;
			star2 <= star2 - 1;
			star3 <= star3 + 1;
			star4 <= star4 - 1;
			star5 <= star5 + 1;
			star6 <= star6 - 1;
			star7 <= star7 + 1;
		end
	end
end





   always @ (posedge clk_i or negedge reset) begin
   if(!reset) begin
      x_aim_1 <= 8'd80;
      y_aim_1 <= 8'd60;
      x_aim_2 <= 8'd80;
      y_aim_2 <= 8'd60;
   end
   else begin
      if(rb1 && !lb1 && !ub1 && !db1) begin
         if(x_aim_1 <=155) begin
            x_aim_1 <= x_aim_1 + 1;
            end
      end//right
      if(rb1 && !lb1 && ub1 && !db1) begin
         if(x_aim_1 <=155 && y_aim_1 >=5) begin
            x_aim_1 <= x_aim_1 + 1;
            y_aim_1 <= y_aim_1 - 1;
            end
      end//right, up
      if(rb1 && !lb1 && !ub1 && db1) begin
         if(x_aim_1 <=155 && y_aim_1 <=115) begin
            x_aim_1 <= x_aim_1 + 1;
            y_aim_1 <= y_aim_1 + 1;
            end
      end//right, down
      if (lb1 && !rb1 && !ub1 && !db1) begin
         if(x_aim_1 >=5) begin
            x_aim_1 <= x_aim_1 - 1;
            end
      end//left
      if (lb1 && !rb1 && ub1 && !db1) begin
         if(x_aim_1 >=5 && y_aim_1 >=5) begin
            x_aim_1 <= x_aim_1 - 1;
            y_aim_1 <= y_aim_1 - 1;
            end
      end//left up
      if (lb1 && !rb1 && !ub1 && db1) begin
         if(x_aim_1 >=5 && y_aim_1 <=115) begin
            x_aim_1 <= x_aim_1 - 1;
            y_aim_1 <= y_aim_1 + 1;
            end
      end//left down
      if(ub1 && !lb1 && !rb1 && !db1) begin
         if(y_aim_1 >=5) begin
            y_aim_1 <= y_aim_1 - 1;
            end
      end//up
      if (db1 && !rb1 && !ub1 && !lb1) begin
         if(y_aim_1 <=115) begin
            y_aim_1 <= y_aim_1 + 1;
            end
      end//down
      //1p aim move
      
      if(rb2 && !lb2 && !ub2 && !db2) begin
         if(x_aim_2 <=155) begin
            x_aim_2 <= x_aim_2 + 1;
            end
      end//right
      if(rb2 && !lb2 && ub2 && !db2) begin
         if(x_aim_2 <=155 && y_aim_2 >=5) begin
            x_aim_2 <= x_aim_2 + 1;
            y_aim_2 <= y_aim_2 - 1;
            end
      end//right, up
      if(rb2 && !lb2 && !ub2 && db2) begin
         if(x_aim_2 <=155 && y_aim_2 <=115) begin
            x_aim_2 <= x_aim_2 + 1;
            y_aim_2 <= y_aim_2 + 1;
            end
      end//right, down
      if (lb2 && !rb2 && !ub2 && !db2) begin
         if(x_aim_2 >=5) begin
            x_aim_2 <= x_aim_2 - 1;
            end
      end//left
      if (lb2 && !rb2 && ub2 && !db2) begin
         if(x_aim_2 >=5 && y_aim_2 >=5) begin
            x_aim_2 <= x_aim_2 - 1;
            y_aim_2 <= y_aim_2 - 1;
            end
      end//left up
      if (lb2 && !rb2 && !ub2 && db2) begin
         if(x_aim_2 >=5 && y_aim_2 <=115) begin
            x_aim_2 <= x_aim_2 - 1;
            y_aim_2 <= y_aim_2 + 1;
            end
      end//left down
      if(ub2 && !lb2 && !rb2 && !db2) begin
         if(y_aim_2 >=5) begin
            y_aim_2 <= y_aim_2 - 1;
            end
      end//up
      if (db2 && !rb2 && !ub2 && !lb2) begin
         if(y_aim_2 <=115) begin
            y_aim_2 <= y_aim_2 + 1;
            end
      end//down
   end//2p aim move
   end
   
   
   always @ (posedge clk_1 or negedge reset) begin
      if(!reset) begin
         target1_x <= 8'd30;
         target1_y <= 8'd10;
         target2_x <= 8'd10;
         target2_y <= 8'd30;
         target3_x <= (random_t+1)*10;
         target3_y <= (random_t+1)*6;
         score_1 <= 5'd0;
         score_2 <= 5'd0;

      end
      else begin
         target3_x <= target3_x +4 ;
         //Target 1 Score 
         if( (x_aim_1 - target1_x)**2 + (y_aim_1 - target1_y)**2 <= 36   )
            begin if( shoot_1 == 0 )
                  begin 
                  score_1 <= score_1 + 1 ;
                  target1_x <= (random_t+1) * 18;
                  target1_y <= (random_t+1) * 13;
                  end 
            end
         else if ( (x_aim_2 - target1_x)**2 + (y_aim_2 - target1_y )**2 <= 36  )
            begin  if( shoot_2 == 0 )
                  begin
                  score_2 <= score_2 + 1; 
                  target1_x <= (random_t+1) * 18;
                  target1_y <= (random_t+1) * 13;
                  end 
         end
         // Target 2 Score
         else if ( (x_aim_1 - target2_x)**2 + (y_aim_1 - target2_y)**2 <= 36   )
            begin   if( shoot_1 == 0 )
                  begin 
                  score_1 <= score_1 + 2 ;
                  target2_x <= (random_t+1) * 18;
                  target2_y <= (random_t+1) * 13;
                  end
            end 
         else if ( (x_aim_2 - target2_x)**2 + (y_aim_2 - target2_y)**2 <= 36  )
            begin  if( shoot_2 == 0 )
                  begin 
                  score_2 <= score_2 + 2 ; 
                  target2_x <= (random_t+1) * 18;
                  target2_y <= (random_t+1) * 13;
               end 
            end 
         // Target 3 Score
         else if ( (x_aim_1 - target3_x)**2 + (y_aim_1 - target3_y)**2 <= 49  )
            begin    if( shoot_1 == 0 )
                  begin
                  score_1 <= score_1 + 2 ;
                  target3_x <= (random_t+1) * 18;
                  target3_y <= (random_t+1) * 13;
                  end 
            end 
         else if ( (x_aim_2 - target3_x)**2 + (y_aim_2 - target3_y)**2 <= 49  )
            begin  if( shoot_2 == 0 ) 
                  begin
                  score_2 <= score_2 + 2 ; 
                  target3_x <= (random_t+1) * 18;
                  target3_y <= (random_t+1) * 13;
                  end 
            end    
         //moving target movement randomization
         else if(random == 3'b000 ) begin
            if( 10<= target2_x <= 144) begin
               target2_x <= target2_x + 2* random;
            end
         end
         else if(random == 3'b001 ) begin
            if( 10<= target2_x <= 144) begin
               target2_x <= target2_x - 2* random;
            end
         end
         else if(random == 3'b010 ) begin
            if( 10 <= target2_y <= 100) begin
               target2_y <= target2_y + 2* random;
            end   
         end
         else if(random == 3'b011 ) begin
            if(10 <= target2_y <= 100) begin
               target2_y <= target2_y - 2* random;
            end
         end
         else if(random == 3'b100 ) begin
            if(10<= target2_x <= 144 && 10 <= target2_y <= 100) begin
               target2_x <= target2_x + 2*random;
               target2_y <= target2_y + 3* random;
            end
         end
         else if(random == 3'b101 ) begin
            if(10<= target2_x <= 144 && 10 <= target2_y <= 100) begin
               target2_x <= target2_x - 2*random;
               target2_y <= target2_y - 2* random;
            end
         end
         else if(random == 3'b110 ) begin
            if(10<= target2_x <= 144 && 10 <= target2_y <= 100) begin
               target2_x <= target2_x + random;
               target2_y <= target2_y - random;
            end
         end
         else if(random == 3'b111 ) begin
            if(10<= target2_x <= 144 && 10 <= target2_y <= 100) begin
               target2_x <= target2_x - random;
               target2_y <= target2_y + random;
            end
         end      
			
         else begin 
            target2_x <= target2_x;
            target2_y <= target2_y;
            end
      end    
   end    
   
	
	
   
   //1p gun state generation
   always @* begin
      if(x_aim_1 + y_aim_1 <= 100) begin gun_state_1 <= 2'd1; end
      else if (x_aim_1 + y_aim_1 > 100 && x_aim_1+ y_aim_1 <= 160 && y_aim_1 <= 80) begin gun_state_1 <= 2'd2; end
      else begin gun_state_1 <= 2'd3; end
   end
   //2p gun state generation
   always @* begin
      if(x_aim_2 - 60 >= y_aim_2 && x_aim_2 >= 60 && y_aim_2 >= 0 ) begin gun_state_2 <= 2'd1; end
      else if (y_aim_2 > 80 || y_aim_2 > 60 + x_aim_2) begin gun_state_2 <= 2'd3; end
      else begin gun_state_2 <= 2'd2; end
   end
   
   
   
   
   always @* begin
      if (!active) begin
         wr <= 1'b1;
         if(!enable) begin 		
				//'S'
				if (x_count == 30 && (y_count >= 33 && y_count <= 38 || y_count >= 44 && y_count <= 47)) begin data <= 3'b000; end
				else if (x_count ==31 && (y_count >=32 && y_count <= 38 || y_count >= 45 && y_count <= 48)) begin data <= 3'b000; end
				else if (x_count ==32 && (y_count >= 31 && y_count <= 33 || y_count >=38 && y_count <= 40 || y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 33 && (y_count >= 31 && y_count <= 33 || y_count >= 39 && y_count <= 40 || y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 34 && (y_count >= 31 && y_count <= 33 || y_count >= 40 && y_count <= 41 || y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 35 && (y_count >= 31 && y_count <= 33 || y_count >= 40 && y_count <= 42 || y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 36 && (y_count >= 32 && y_count <= 35 || y_count >= 41 && y_count <= 48)) begin data <= 3'b000; end
				else if (x_count == 37 && (y_count >= 33 && y_count <= 36 || y_count >= 42 && y_count <= 47)) begin data <= 3'b000; end
				//'H'
				else if ((x_count == 41 || x_count == 42 || x_count == 51 || x_count == 52 ) && (y_count ==31 || y_count == 49)) begin data <= 3'b000; end
				else if ((x_count == 43 || x_count == 44 || x_count == 49 || x_count == 50 ) && (y_count >= 31 && y_count <= 49)) begin data <= 3'b000; end
				else if ((x_count >= 45 && x_count <= 48) && (y_count >= 39 && y_count <= 41)) begin data <= 3'b000; end
				//'O'
				else if ((x_count == 55 || x_count == 65 || x_count == 68 || x_count == 78) && (y_count >= 37 && y_count <= 43)) begin data <= 3'b000; end
				else if ((x_count == 56 || x_count == 64 || x_count == 69 || x_count == 77) && (y_count >= 34 && y_count <= 46)) begin data <= 3'b000; end
				else if ((x_count == 57 || x_count == 63 || x_count == 70 || x_count == 76) && (y_count >= 32 && y_count <= 37 || y_count >= 43 && y_count <= 48)) begin data <= 3'b000; end
				else if ((x_count == 58 || x_count == 62 || x_count == 71 || x_count == 75) && (y_count >= 31 && y_count <= 34 || y_count >= 46 && y_count <= 49)) begin data <= 3'b000; end
				else if ((x_count == 59 || x_count == 60 || x_count == 61 || x_count == 72 || x_count == 73 || x_count == 74) && (y_count >= 31 && y_count <= 33 || y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				//'T'
				else if ((x_count == 81 || x_count == 90) && (y_count >= 31 && y_count <= 33)) begin data <= 3'b000; end
				else if ((x_count == 82 || x_count == 89) && (y_count >= 31 && y_count <= 32)) begin data <= 3'b000; end
				else if ((x_count == 83 || x_count == 84 || x_count == 87 || x_count == 88) && (y_count >= 31 && y_count <= 32 || y_count == 49)) begin data <= 3'b000; end
				else if ((x_count == 85 || x_count == 86) && (y_count >= 31 && y_count <= 49)) begin data <= 3'b000; end
				//'I'
				else if ((x_count == 94 || x_count == 95 || x_count == 98 || x_count == 99) && (y_count == 31 || y_count == 49)) begin data <= 3'b000; end
				else if ((x_count == 96 || x_count == 97) && (y_count >= 31 && y_count <= 49)) begin data <= 3'b000; end
				//'N'
				else if ((x_count == 104 || x_count == 105 || x_count == 111 || x_count == 112) && (y_count >= 31 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 106 && (y_count >= 33 && y_count <= 35)) begin data <= 3'b000; end
				else if (x_count == 107 && (y_count >= 34 && y_count <= 39)) begin data <= 3'b000; end
				else if (x_count == 108 && (y_count >= 37 && y_count <= 43)) begin data <= 3'b000; end
				else if (x_count == 109 && (y_count >= 41 && y_count <= 46)) begin data <= 3'b000; end
				else if (x_count == 110 && (y_count >= 45 && y_count <= 47)) begin data <= 3'b000; end
				//'G'
				else if (x_count == 116 && (y_count >= 36 && y_count <= 44)) begin data <= 3'b000; end
				else if (x_count == 117 && (y_count >= 33 && y_count <= 47)) begin data <= 3'b000; end
				else if (x_count == 118 && (y_count >= 32 && y_count <= 37 || y_count >= 43 && y_count <= 48)) begin data <= 3'b000; end
				else if (x_count == 119 && (y_count >= 31 && y_count <= 34 || y_count >= 46 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 120 && (y_count >= 31 && y_count <= 33 || y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				else if ((x_count == 121 || x_count == 122) && (y_count >= 31 && y_count <= 33 || y_count >= 39 && y_count <= 41 ||y_count >= 47 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 123 && (y_count >= 31 && y_count <= 34 || y_count >= 39 && y_count <= 41 || y_count >= 46 && y_count <= 49)) begin data <= 3'b000; end
				else if (x_count == 124 && (y_count >= 32 && y_count <= 36 || y_count >= 40 && y_count <= 48)) begin data <= 3'b000; end
				else if (x_count == 125 && (y_count >= 33 && y_count <= 36 || y_count >= 41 && y_count <= 47)) begin data <= 3'b000; end
				//'!'
				else if ((x_count == 130 || x_count == 131) && (y_count >= 31 && y_count <= 49)) begin 
					if (y_count == 45 || y_count == 46) begin data <= 3'b111; end
					else begin data <= 3'b000; end
				end
				
				else if (y_count >= 80) begin
					if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
						begin data <= 3'b000; end
					else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
						begin data <= 3'b000; end
					else begin data <= 3'b010; end
				end
				// grass
				
				else if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
				else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
				//sun

			
				else if (((x_count - cloud01)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud02)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud03)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud11)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud12)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud13)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud21)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud22)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud23)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud31)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud32)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud33)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud34)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud41)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud42)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud43)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				//cloud
				

				else begin data<= 3'b011; end
				//sky
			end
         else begin

			if (score_1 <= 15 && score_2 <= 15) begin
			if (start_cnt <= 1) begin  

				if ((y_count == 43 || y_count == 78) &&(x_count >= 69 && x_count <= 92)) begin data <= 3'b000; end
				else if ((y_count == 44 || y_count == 77) && (x_count >= 67 && x_count <= 94)) begin data <= 3'b000; end
				else if ((y_count == 45 || y_count == 76) && (x_count >= 65 && x_count <= 95)) begin data <= 3'b000; end
				else if ((y_count == 46 || y_count == 75) && (x_count >= 64 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 47 || y_count == 74) && (x_count >= 63 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count >= 48 && y_count <= 50 || y_count <= 73 && y_count >= 71) && (x_count >= 62 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count >= 51 && y_count <= 54 || y_count <= 70 && y_count >= 67) && (x_count >= 62 && x_count <= 71 || x_count >= 86 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 55 || y_count == 66) && (x_count >= 86 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 56 || y_count == 65) && (x_count >= 86 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count >= 57 && y_count <= 64) && (x_count >= 75 && x_count <= 96)) begin data <= 3'b000; end
				else if (y_count >= 80) begin
					if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
						begin data <= 3'b000; end
					else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
						begin data <= 3'b000; end
					else begin data <= 3'b010; end
				end
				// grass
				
				else if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
				else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
				//sun
			
				else if (((x_count - cloud01)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud02)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud03)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud11)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud12)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud13)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud21)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud22)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud23)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud31)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud32)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud33)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud34)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud41)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud42)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud43)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				//cloud
				

				else begin data<= 3'b011; end
				//sky
			end
			
			else if (start_cnt >= 2 && start_cnt <= 3) begin  

				if (y_count == 43 && (x_count >= 68 && x_count <= 91)) begin data <= 3'b000; end
				else if (y_count == 44 && (x_count >= 66 && x_count <= 92)) begin data <= 3'b000; end
				else if (y_count == 45 && (x_count >= 65 && x_count <= 93)) begin data <= 3'b000; end
				else if (y_count == 46 && (x_count >= 64 && x_count <= 94)) begin data <= 3'b000; end
				else if (y_count == 47 && (x_count >= 63 && x_count <= 95)) begin data <= 3'b000; end
				else if ((y_count >= 48 && y_count <= 50) && (x_count >= 62 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count >= 51 && y_count <= 53) && (x_count >= 62 && x_count <= 71 || x_count >= 86 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 54) && (x_count >= 62 && x_count <= 71 || x_count >= 85 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 55) && (x_count >= 83 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 56) && (x_count >= 82 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 57) && (x_count >= 81 && x_count <= 96)) begin data <= 3'b000; end
				else if ((y_count == 58) && (x_count >= 79 && x_count <= 95)) begin data <= 3'b000; end
				else if ((y_count == 59) && (x_count >= 78 && x_count <= 93)) begin data <= 3'b000; end
				else if ((y_count == 60) && (x_count >= 77 && x_count <= 92)) begin data <= 3'b000; end
				else if ((y_count == 61) && (x_count >= 75 && x_count <= 91)) begin data <= 3'b000; end
				else if ((y_count == 62) && (x_count >= 74 && x_count <= 89)) begin data <= 3'b000; end
				else if ((y_count == 63) && (x_count >= 73 && x_count <= 88)) begin data <= 3'b000; end
				else if ((y_count == 64) && (x_count >= 71 && x_count <= 87)) begin data <= 3'b000; end
				else if ((y_count == 65) && (x_count >= 70 && x_count <= 85)) begin data <= 3'b000; end
				else if ((y_count == 66) && (x_count >= 69 && x_count <= 84)) begin data <= 3'b000; end
				else if ((y_count == 67) && (x_count >= 67 && x_count <= 83)) begin data <= 3'b000; end
				else if ((y_count == 68) && (x_count >= 66 && x_count <= 81)) begin data <= 3'b000; end
				else if ((y_count == 69) && (x_count >= 65 && x_count <= 80)) begin data <= 3'b000; end
				else if ((y_count == 70) && (x_count >= 63 && x_count <= 78)) begin data <= 3'b000; end
				else if ((y_count >= 71 && y_count <= 78) && (x_count >= 62 && x_count <= 96)) begin data <= 3'b000; end
				//''2'
			
				else if (y_count >= 80) begin
					if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
						begin data <= 3'b000; end
					else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
						begin data <= 3'b000; end
					else begin data <= 3'b010; end
				end
				// grass
				
				else if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
				else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
				//sun
			
				else if (((x_count - cloud01)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud02)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud03)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud11)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud12)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud13)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud21)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud22)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud23)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud31)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud32)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud33)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud34)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud41)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud42)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud43)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				//cloud
				

				else begin data<= 3'b011; end
				//sky
			end
			
			
			else if (start_cnt >= 4 && start_cnt <= 5) begin  

				if (y_count == 43 && (x_count >= 76 && x_count <= 84)) begin data <= 3'b000; end
				else if (y_count == 44 && (x_count >= 74 && x_count <= 84)) begin data <= 3'b000; end
				else if (y_count == 45 && (x_count >= 72 && x_count <= 84)) begin data <= 3'b000; end
				else if (y_count == 46 && (x_count >= 70 && x_count <= 84)) begin data <= 3'b000; end
				else if (y_count == 47 && (x_count >= 68 && x_count <= 84)) begin data <= 3'b000; end
				else if (y_count == 48 && (x_count >= 67 && x_count <= 84)) begin data <= 3'b000; end
				else if ((y_count == 49 || y_count == 50 || y_count == 51) && (x_count >= 66 && x_count <= 84)) begin data <= 3'b000; end
				else if (y_count == 52 && (x_count >= 67 && x_count <= 84)) begin 
					if (x_count == 75) begin data <= 3'b111; end
					else begin data <= 3'b000; end
					end
				else if (y_count == 53 && (x_count >= 67 && x_count <= 84)) begin 
					if (x_count >= 73 && x_count <= 75) begin data <= 3'b111; end
					else begin data <= 3'b000; end
					end
				else if ((y_count >= 54 && y_count <= 72) && (x_count >= 76 && x_count <= 84)) begin data <= 3'b000; end
				else if ((y_count >= 73 && y_count <= 78) && (x_count >= 66 && x_count <= 94)) begin data <= 3'b000; end
				
				else if (y_count >= 80) begin
					if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
						begin data <= 3'b000; end
					else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
						begin data <= 3'b000; end
					else begin data <= 3'b010; end
				end
				// grass
				
				else if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
				else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
				//sun
				
			
				else if (((x_count - cloud01)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud02)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud03)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud11)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud12)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud13)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud21)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud22)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud23)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud31)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud32)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud33)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud34)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud41)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud42)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				else if (((x_count - cloud43)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
				//cloud
				

				else begin data<= 3'b011; end
				//sky
			end
			
			
			else begin
			
            if( x_count == x_aim_1 - 1 && y_count == y_aim_1 + 1 || x_count == x_aim_1 - 1 && y_count == y_aim_1 - 1 || x_count == x_aim_1 + 1 && y_count == y_aim_1 + 1 || x_count == x_aim_1 + 1 && y_count == y_aim_1 - 1) begin if(shoot_1 == 1) data<=3'b000;else data <=3'b110; end
            else if ( (x_count - x_aim_1)**2 + (y_count- y_aim_1)**2 <= 9 ) begin data<=3'b100; end//1p red aim
            
            else if( x_count == x_aim_2 - 1 && y_count == y_aim_2 + 1 || x_count == x_aim_2 - 1 && y_count == y_aim_2 - 1 || x_count == x_aim_2 + 1 && y_count == y_aim_2 + 1 || x_count == x_aim_2 + 1 && y_count == y_aim_2 - 1)  begin if(shoot_2 == 1) data<=3'b000;else data <=3'b110; end
            else if ( (x_count - x_aim_2)**2 + (y_count- y_aim_2)**2 <= 9 ) begin data<=3'b001; end//2p blue aim
             // Stationary Target
            else if ( (x_count - target1_x)**2 + (y_count- target1_y)**2 <= 1 ) begin data<=3'b000; end
            else if ( (x_count - target1_x)**2 + (y_count- target1_y)**2 <= 16 ) begin data<=3'b110; end
            else if ( (x_count - target1_x)**2 + (y_count- target1_y)**2 <= 25 ) begin data<=3'b100; end
            else if ( (x_count - target1_x)**2 + (y_count- target1_y)**2 <= 36 ) begin data<=3'b001; end
            else if ( (x_count - target1_x)**2 + (y_count- target1_y)**2 <= 49 ) begin data<=3'b000; end
            else if ( (x_count - target1_x)**2 + (y_count- target1_y)**2 <= 64 ) begin data<=3'b111; end
            //Moving target
            else if ( (x_count - target2_x)**2 + (y_count- target2_y)**2 <= 9 ) begin data<=3'b111; end
            else if ( (x_count - target2_x)**2 + (y_count- target2_y)**2 <= 25 ) begin data<=3'b000; end
            else if ( (x_count - target2_x)**2 + (y_count- target2_y)**2 <= 36 ) begin data<=3'b001; end
            else if ( (x_count - target2_x)**2 + (y_count- target2_y)**2 <= 49 ) begin data<=3'b100; end
            else if ( (x_count - target2_x)**2 + (y_count- target2_y)**2 <= 64 ) begin data<=3'b110; end
            else if ( (x_count - target2_x)**2 + (y_count- target2_y)**2 <= 81 ) begin data<=3'b000; end
            //Sliding Target
            else if ( (x_count - target3_x)**2 + (y_count- target3_y)**2 <= 16 ) begin data<=3'b111; end
            else if ( (x_count - target3_x)**2 + (y_count- target3_y)**2 <= 36 ) begin data<=3'b011; end
            else if ( (x_count - target3_x)**2 + (y_count- target3_y)**2 <= 49 ) begin data<=3'b100; end
            else if ( (x_count - target3_x)**2 + (y_count- target3_y)**2 <= 64 ) begin data<=3'b110; end
            else if ( (x_count - target3_x)**2 + (y_count- target3_y)**2 <= 81 ) begin data<=3'b101; end
            
            //Cloud Gen
            else if (((x_count - cloud11)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud12)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud13)**2)+((y_count - 50)**2) <= 16 ) begin data <= 3'b111; end

            else if (((x_count - cloud21)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud22)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud23)**2)+((y_count - 30)**2) <= 16 ) begin data <= 3'b111; end

            else if (((x_count - cloud31)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud32)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud33)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud34)**2)+((y_count - 60)**2) <= 16 ) begin data <= 3'b111; end

            else if (((x_count - cloud41)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud42)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
            else if (((x_count - cloud43)**2)+((y_count - 40)**2) <= 16 ) begin data <= 3'b111; end
            //cloud
            
            // gun1 tri state
            else if (x_count <= 28 && y_count >= 94) begin
               case(gun_state_1)
            2'd1 :begin if(x_count == 2 && y_count == 120) begin data<= 3'b000; end
                  else if(x_count == 3 && (y_count <= 120 && y_count >=101)) begin data<= 3'b000; end
                  else if(x_count == 4 && (y_count <= 120 && y_count >=98)) begin 
                        if (y_count==101 || y_count == 102 || y_count >=104 && y_count <= 108) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 5 && (y_count <= 120 && y_count >=96)) begin 
                        if (y_count==104 || y_count == 108 || y_count == 107 || y_count >= 99  && y_count <= 102) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 6 && (y_count <= 120 && y_count >=95)) begin 
                        if (y_count == 108 || y_count==107 || y_count == 106 || y_count == 104 || y_count >= 100 && y_count <= 102 || y_count == 98 || y_count == 97) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 7 && (y_count <= 120 && y_count >=94)) begin 
                        if (y_count == 104 || y_count >= 106 &&y_count <= 108 || y_count >= 100 && y_count <= 102 || y_count >= 95 && y_count <= 98) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 8 && (y_count <= 120 && y_count >=94)) begin 
                        if (y_count == 104 || y_count == 107 || y_count == 108 || y_count >= 100 &&  y_count <= 102 || y_count >= 95 && y_count <= 98) begin data <= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 9 && (y_count <= 120 && y_count >=94)) begin 
                        if (y_count >= 104 && y_count <= 108 || y_count == 101 || y_count == 102 || y_count >= 95 && y_count <= 98) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end   
                  else if(x_count == 10 && (y_count <= 120 && y_count >=94)) begin 
                        if (y_count == 114 || y_count >= 95 && y_count <= 100 || y_count == 118) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 11 && (y_count <= 109 && y_count >=94) || (y_count >= 118 && y_count <= 120)) begin 
                        if (y_count == 102 || y_count >= 95 && y_count <= 98 || y_count >= 104 && y_count <= 106) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 12 && (y_count <= 106 && y_count >=94)) begin 
                        if (y_count == 103 || y_count >= 99 && y_count <= 101 || y_count == 95) begin data<= 3'b111; end
                        else begin data<= 3'b000; end
                        end
                  else if(x_count == 13 && (y_count <= 103 && y_count >=94)) begin data<= 3'b000; end
                  else if (x_count == 14 || x_count == 15 && (y_count >= 95 && y_count <= 99)) begin
                     if (shoot_1 == 0) begin
                        if (x_count == 14 && (y_count >= 95 && y_count <= 99)) begin data <= 3'b110; end
                        else if (x_count == 14 && y_count == 94 || x_count == 15 && (y_count == 97 || y_count == 99)) begin data <= 3'b100; end
                        else begin data <= 3'b010; end
                     end
                     else begin data <= 3'b010; end
                  end   
                  else begin data <= 3'b010; end
                  end//gun1 upper
            2'd2 :begin if(x_count == 2 && (y_count <= 120 && 114)) begin data<= 3'b000; end
            else if(x_count == 3 && (y_count <= 120 && y_count >=108)) begin data<= 3'b000; end
            else if(x_count == 4 && (y_count <= 120 && y_count >=106)) begin 
                  if (y_count==111 || y_count == 108 || y_count ==109) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 5 && (y_count <= 120 && y_count >=105)) begin 
                  if (y_count==111 || y_count == 108 || y_count ==109 || y_count == 106) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 6 && (y_count <= 120 && y_count >=104)) begin 
                  if (y_count==112 || y_count == 110 || y_count ==109 || y_count == 106 || y_count == 107) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 7 && (y_count <= 120 && y_count >=103)) begin 
                  if (y_count==112 || y_count == 110 || y_count ==109 || y_count == 106 || y_count == 107 || y_count == 104) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 8 && (y_count <= 120 && y_count >=102)) begin 
                  if (y_count==108 || y_count == 107 || y_count ==105 || y_count == 104) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 9 && (y_count <= 120 && y_count >=101)) begin 
                  if (y_count==117 || y_count == 114 || y_count <=112 && y_count >= 109 || y_count == 107 || y_count == 105 || y_count == 104 || y_count == 102) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 10 && (y_count <= 119 && y_count >=100)) begin 
                  if (y_count <=111 && y_count >= 108 || y_count == 106 || y_count ==105 || y_count == 103 || y_count == 102 || y_count == 101) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 11 && (y_count <= 112 && y_count >= 99)) begin 
                  if (y_count <=103 && y_count >= 100 || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 12 && (y_count <= 110 && y_count >= 98)) begin 
                  if (y_count ==105 || y_count == 110 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 13 && (y_count <= 109 && y_count >= 97)) begin 
                  if (y_count <=109 && y_count >= 104 || y_count == 97) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 14 && (y_count <= 108 && y_count >= 96)) begin 
                  if (y_count ==103 || y_count == 108 || y_count == 96) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 15 && (y_count <= 107 && y_count >= 96)) begin 
                  if (y_count == 96 || y_count == 107 || y_count == 106 || y_count == 102) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 16 && (y_count <= 105 && y_count >= 97)) begin 
                  if (y_count == 97 || y_count == 105 || y_count == 101) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 17 && (y_count <= 104 && y_count >= 97)) begin 
                  if (y_count == 97 || y_count == 104 || y_count == 100) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 18 && (y_count <= 103 && y_count >=98)) begin data<= 3'b000; end
            else if ((x_count >= 16 && x_count <= 20) && (y_count >= 94 && y_count <= 98)) begin
                     if (shoot_1 == 0) begin
                        if (x_count == 16 && (y_count == 95 || y_count == 96) || x_count == 17 && (y_count == 96) || x_count == 18 && (y_count == 96 || y_count == 97) || x_count == 19 && (y_count == 98)) begin data <= 3'b110; end
                        else if (x_count == 16 && y_count == 94 || x_count == 18 && y_count == 95 || x_count == 20 && y_count == 98) begin data <= 3'b100; end
                        else begin data <= 3'b010; end
                     end
                     else begin data <= 3'b010; end
                  end
            else begin data <= 3'b010; end
            end//gun 1 middle
            2'd3: begin if(x_count == 2 && (y_count <= 120 && y_count >=118)) begin data<= 3'b000; end
            else if(x_count == 3 && (y_count <= 120 && y_count >=113)) begin data<= 3'b000; end
            else if(x_count == 4 && (y_count <= 120 && y_count >=109)) begin data<= 3'b000; end
            else if(x_count == 5 && (y_count <= 120 && y_count >=106)) begin 
                  if (y_count==110 || y_count == 109) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 6 && (y_count <= 120 && y_count >=105)) begin 
                  if (y_count==110 || y_count == 108 || y_count == 107) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 7 && (y_count <= 120 && y_count >=104)) begin 
                  if (y_count == 111 || y_count==110 || y_count == 108 || y_count == 107 || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 8 && (y_count <= 120 && y_count >=104)) begin 
                  if (y_count == 118 || y_count == 109 || y_count == 108 || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 9 && (y_count <= 120 && y_count >=103)) begin 
                  if (y_count == 115 || y_count == 111 || y_count == 106 || y_count == 105 || y_count == 104) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 10 && (y_count <= 118 && y_count >=103)) begin 
                  if (y_count == 112 || (y_count <= 110 && y_count >= 107) || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 11 && (y_count <= 114 && y_count >=102)) begin 
                  if ((y_count <= 110 && y_count >= 107) || y_count == 105 || y_count == 103) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 12 && (y_count <= 110 && y_count >=102)) begin 
                  if (y_count == 110 || y_count == 105 || y_count == 102) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 13 && (y_count <= 110 && y_count >=101)) begin 
                  if (y_count == 104 || y_count == 102) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end   
            else if(x_count == 14 && (y_count <= 109 && y_count >=101)) begin 
                  if (y_count == 109 || y_count == 104 || y_count == 103 || y_count == 101) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end   
            else if(x_count == 15 && (y_count <= 109 && y_count >=100)) begin 
                  if (y_count == 103 || y_count == 102 || y_count == 101) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 16 && (y_count <= 109 && y_count >=100)) begin 
                  if (y_count == 109 || y_count == 103 || y_count == 100) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 17 && (y_count <= 108 && y_count >= 99)) begin 
                  if (y_count == 108 || y_count == 107 || y_count == 103 || y_count == 99) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 18 && (y_count <= 107 && y_count >=99)) begin 
                  if (y_count == 107 || y_count == 102 || y_count == 99) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 19 && (y_count <= 107 && y_count >=98)) begin 
                  if (y_count == 107 || y_count == 102 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 20 && (y_count <= 106 && y_count >=98)) begin 
                  if (y_count == 106 || y_count == 101 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 21 && (y_count <= 106 && y_count >=97)) begin 
                  if (y_count == 106 || y_count == 101 || y_count == 97) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 22 && (y_count <= 105 && y_count >=97)) begin 
                  if (y_count == 105 || y_count == 100 || y_count == 97) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 23 && (y_count <= 105 && y_count >=98)) begin 
                  if (y_count == 105 || y_count == 100 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 24 && (y_count <= 104 && y_count >=98)) begin 
                  if (y_count == 104 || y_count == 99 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 25 && (y_count <= 104 && y_count >=99)) begin data<= 3'b000; end
            else if ((x_count >= 23 && x_count <= 27) && (y_count >= 96 && y_count <= 103)) begin
							if (shoot_1 == 0) begin
								if (x_count == 23 && (y_count == 97) || x_count == 24 && (y_count == 97) || x_count == 25 && (y_count == 98) || x_count == 26 && (y_count >= 98 && y_count <= 103)) begin data <= 3'b110; end
								else if (x_count == 24 && y_count == 96 || x_count == 26 && y_count == 97 || x_count == 27 && (y_count == 98 || y_count == 100 || y_count == 102)) begin data <= 3'b100; end
								else begin data <= 3'b010; end
							end
							else begin data <= 3'b010; end
						end	
				else begin data <= 3'b010; end
				end//gun1 under
            endcase
            end
 
             else if (x_count >= 133 && y_count >= 94) begin
               case(gun_state_2)
               2'd1 : begin //gun 2_upper
            if(x_count == 159 && y_count == 120) begin data<= 3'b000; end
            else if(x_count == 158 && (y_count <= 120 && y_count >=101)) begin data<= 3'b000; end
            else if(x_count == 157 && (y_count <= 120 && y_count >=98)) begin 
                  if (y_count==101 || y_count == 102 || y_count >=104 && y_count <= 108) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 156 && (y_count <= 120 && y_count >=96)) begin 
                  if (y_count==104 || y_count == 108 || y_count == 107 || y_count >= 99  && y_count <= 102) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 155 && (y_count <= 120 && y_count >=95)) begin 
                  if (y_count == 108 || y_count==107 || y_count == 106 || y_count == 104 || y_count >= 100 && y_count <= 102 || y_count == 98 || y_count == 97) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 154 && (y_count <= 120 && y_count >=94)) begin 
                  if (y_count == 104 || y_count >= 106 &&y_count <= 108 || y_count >= 100 && y_count <= 102 || y_count >= 95 && y_count <= 98) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 153 && (y_count <= 120 && y_count >=94)) begin 
                  if (y_count == 104 || y_count == 107 || y_count == 108 || y_count >= 100 &&  y_count <= 102 || y_count >= 95 && y_count <= 98) begin data <= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 152 && (y_count <= 120 && y_count >=94)) begin 
                  if (y_count >= 104 && y_count <= 108 || y_count == 101 || y_count == 102 || y_count >= 95 && y_count <= 98) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end   
            else if(x_count == 151 && (y_count <= 120 && y_count >=94)) begin 
                  if (y_count == 114 || y_count >= 95 && y_count <= 100 || y_count == 118) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 150 && (y_count <= 109 && y_count >=94) || (y_count >= 118 && y_count <= 120)) begin 
                  if (y_count == 102 || y_count >= 95 && y_count <= 98 || y_count >= 104 && y_count <= 106) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 149 && (y_count <= 106 && y_count >=94)) begin 
                  if (y_count == 103 || y_count >= 99 && y_count <= 101 || y_count == 95) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 148 && (y_count <= 103 && y_count >=94)) begin data<= 3'b000; end
				else if (x_count == 147 || x_count == 146 && (y_count >= 95 && y_count <= 99)) begin
							if (shoot_2 == 0) begin
								if (x_count == 147 && (y_count >= 96 && y_count <= 99)) begin data <= 3'b110; end
								else if (x_count == 147 && y_count == 95 || x_count == 146 && (y_count == 97 || y_count == 99)) begin data <= 3'b100; end
								else begin data <= 3'b010; end
							end
							else begin data <= 3'b010; end
						end	
				else begin data <= 3'b010; end
				end
            2'd2 : begin //gun 2_middle
            if(x_count == 159 && (y_count <= 120 && 114)) begin data<= 3'b000; end
            else if(x_count == 158 && (y_count <= 120 && y_count >=108)) begin data<= 3'b000; end
            else if(x_count == 157 && (y_count <= 120 && y_count >=106)) begin 
                  if (y_count==111 || y_count == 108 || y_count ==109) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 156 && (y_count <= 120 && y_count >=105)) begin 
                  if (y_count==111 || y_count == 108 || y_count ==109 || y_count == 106) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 155 && (y_count <= 120 && y_count >=104)) begin 
                  if (y_count==112 || y_count == 110 || y_count ==109 || y_count == 106 || y_count == 107) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 154 && (y_count <= 120 && y_count >=103)) begin 
                  if (y_count==112 || y_count == 110 || y_count ==109 || y_count == 106 || y_count == 107 || y_count == 104) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 153 && (y_count <= 120 && y_count >=102)) begin 
                  if (y_count==108 || y_count == 107 || y_count ==105 || y_count == 104) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 152 && (y_count <= 120 && y_count >=101)) begin 
                  if (y_count==117 || y_count == 114 || y_count <=112 && y_count >= 109 || y_count == 107 || y_count == 105 || y_count == 104 || y_count == 102) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 151 && (y_count <= 119 && y_count >=100)) begin 
                  if (y_count <=111 && y_count >= 108 || y_count == 106 || y_count ==105 || y_count == 103 || y_count == 102 || y_count == 101) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 150 && (y_count <= 112 && y_count >= 99)) begin 
                  if (y_count <=103 && y_count >= 100 || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 149 && (y_count <= 110 && y_count >= 98)) begin 
                  if (y_count ==105 || y_count == 110 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 148 && (y_count <= 109 && y_count >= 97)) begin 
                  if (y_count <=109 && y_count >= 104 || y_count == 97) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 147 && (y_count <= 108 && y_count >= 96)) begin 
                  if (y_count ==103 || y_count == 108 || y_count == 96) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 146 && (y_count <= 107 && y_count >= 96)) begin 
                  if (y_count == 96 || y_count == 107 || y_count == 106 || y_count == 102) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 145 && (y_count <= 105 && y_count >= 97)) begin 
                  if (y_count == 97 || y_count == 105 || y_count == 101) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 144 && (y_count <= 104 && y_count >= 97)) begin 
                  if (y_count == 97 || y_count == 104 || y_count == 100) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 143 && (y_count <= 103 && y_count >=98)) begin data<= 3'b000; end
            else if ((x_count >= 141 && x_count <= 145) && (y_count >= 94 && y_count <= 98)) begin
							if (shoot_2 == 0) begin
								if (x_count == 145 && (y_count == 95 || y_count == 96) || x_count == 144 && (y_count == 96) || x_count == 143 && (y_count == 96 || y_count == 97) || x_count == 142 && (y_count == 98)) begin data <= 3'b110; end
								else if (x_count == 145 && y_count == 94 || x_count == 143 && y_count == 95 || x_count == 141 && y_count == 98) begin data <= 3'b100; end
								else begin data <= 3'b010; end
							end
							else begin data <= 3'b010; end
						end
				else begin data <= 3'b010; end
				end
				//gun2_middle
            2'd3 : begin //gun 2 under
            if(x_count == 159 && (y_count <= 120 && y_count >=118)) begin data<= 3'b000; end
            else if(x_count == 158 && (y_count <= 120 && y_count >=113)) begin data<= 3'b000; end
            else if(x_count == 157 && (y_count <= 120 && y_count >=109)) begin data<= 3'b000; end
            else if(x_count == 156 && (y_count <= 120 && y_count >=106)) begin 
                  if (y_count==110 || y_count == 109) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 155 && (y_count <= 120 && y_count >=105)) begin 
                  if (y_count==110 || y_count == 108 || y_count == 107) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 154 && (y_count <= 120 && y_count >=104)) begin 
                  if (y_count == 111 || y_count==110 || y_count == 108 || y_count == 107 || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 153 && (y_count <= 120 && y_count >=104)) begin 
                  if (y_count == 118 || y_count == 109 || y_count == 108 || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 152 && (y_count <= 120 && y_count >=103)) begin 
                  if (y_count == 115 || y_count == 111 || y_count == 106 || y_count == 105 || y_count == 104) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 151 && (y_count <= 118 && y_count >=103)) begin 
                  if (y_count == 112 || (y_count <= 110 && y_count >= 107) || y_count == 105) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 150 && (y_count <= 114 && y_count >=102)) begin 
                  if ((y_count <= 110 && y_count >= 107) || y_count == 105 || y_count == 103) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 149 && (y_count <= 110 && y_count >=102)) begin 
                  if (y_count == 110 || y_count == 105 || y_count == 102) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 148 && (y_count <= 110 && y_count >=101)) begin 
                  if (y_count == 104 || y_count == 102) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end   
            else if(x_count == 147 && (y_count <= 109 && y_count >=101)) begin 
                  if (y_count == 109 || y_count == 104 || y_count == 103 || y_count == 101) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end   
            else if(x_count == 146 && (y_count <= 109 && y_count >=100)) begin 
                  if (y_count == 103 || y_count == 102 || y_count == 101) begin data<= 3'b111; end
                  else begin data<= 3'b000; end
                  end
            else if(x_count == 145 && (y_count <= 109 && y_count >=100)) begin 
                  if (y_count == 109 || y_count == 103 || y_count == 100) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 144 && (y_count <= 108 && y_count >= 99)) begin 
                  if (y_count == 108 || y_count == 107 || y_count == 103 || y_count == 99) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 143 && (y_count <= 107 && y_count >=99)) begin 
                  if (y_count == 107 || y_count == 102 || y_count == 99) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 142 && (y_count <= 107 && y_count >=98)) begin 
                  if (y_count == 107 || y_count == 102 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 141 && (y_count <= 106 && y_count >=98)) begin 
                  if (y_count == 106 || y_count == 101 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 140 && (y_count <= 106 && y_count >=97)) begin 
                  if (y_count == 106 || y_count == 101 || y_count == 97) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 139 && (y_count <= 105 && y_count >=97)) begin 
                  if (y_count == 105 || y_count == 100 || y_count == 97) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 138 && (y_count <= 105 && y_count >=98)) begin 
                  if (y_count == 105 || y_count == 100 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 137 && (y_count <= 104 && y_count >=98)) begin 
                  if (y_count == 104 || y_count == 99 || y_count == 98) begin data<= 3'b000; end
                  else begin data<= 3'b111; end
                  end
            else if(x_count == 136 && (y_count <= 104 && y_count >=99)) begin data<= 3'b000; end 
            else if ((x_count >= 134 && x_count <= 138) && (y_count >= 96 && y_count <= 103)) begin
							if (shoot_2 == 0) begin
								if (x_count == 138 && (y_count == 97) || x_count == 137 && (y_count == 97) || x_count == 136 && (y_count == 98) || x_count == 135 && (y_count >= 98 && y_count <= 103)) begin data <= 3'b110; end
								else if (x_count == 137 && y_count == 96 || x_count == 135 && y_count == 97 || x_count == 134 && (y_count == 98 || y_count == 100 || y_count == 102)) begin data <= 3'b100; end
								else begin data <= 3'b010; end
							end
							else begin data <= 3'b010; end
						end	
				else begin data <= 3'b010; end
				end//gun 2 under
            endcase
            end
   
            else if ( x_count == 39 && y_count >= 114) begin data <= 3'b000; end
            else if ( x_count == 121 && y_count >= 114) begin data <= 3'b000; end
            else if ( 39 <= x_count && x_count <= 121 && y_count == 120 ) begin data <= 3'b000; end
            else if ( 39 <= x_count && x_count <= 121 && y_count == 117 ) begin data <= 3'b000; end
            else if ( 39 <= x_count && x_count <= 121 && y_count == 114 ) begin data <= 3'b000; end
              //Score_1 Score cuts down on blue bar
            else if ( score_1 == 0 &&   40 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 1 &&   45 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 2 &&   50 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end   
            else if ( score_1 == 3 &&   55 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 4 &&   60 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end   
            else if ( score_1 == 5 &&   65 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 6 &&   70 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end   
            else if ( score_1 == 7 &&   75 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 8 &&   80 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 9 &&   85 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 10 &&  90 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end   
            else if ( score_1 == 11 &&  95 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 12 &&  100 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 13 &&  105 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 14 &&  110 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
            else if ( score_1 == 15 &&  115 <= x_count && x_count <= 120 && y_count >= 118 && y_count <= 119) begin data <= 3'b001; end
                     //Score_2 Score Cuts down on red bar 
            else if ( score_2 == 0 && x_count >= 40 && x_count <= 120 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 1 && x_count >= 40 && x_count <= 115 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 2 && x_count >= 40 && x_count <= 110 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end   
            else if ( score_2 == 3 && x_count >= 40 && x_count <= 105 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 4 && x_count >= 40 && x_count <= 100 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end   
            else if ( score_2 == 5 && x_count >= 40 && x_count <= 95 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 6 && x_count >= 40 && x_count <= 90 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end   
            else if ( score_2 == 7 && x_count >= 40 && x_count <= 85 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 8 && x_count >= 40 && x_count <= 80 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 9 && x_count >= 40 && x_count <= 75 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 10 && x_count >= 40 && x_count <= 70 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end   
            else if ( score_2 == 11 && x_count >= 40 && x_count <= 65 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 12 && x_count >= 40 && x_count <= 60 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 13 && x_count >= 40 && x_count <= 55 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 14 && x_count >= 40 && x_count <= 50 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
            else if ( score_2 == 15 && x_count >= 40 && x_count <= 45 && y_count >= 115 && y_count <= 116 ) begin data <= 3'b100; end
				else if (y_count >= 80) begin
						if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
							begin data <= 3'b000; end
						else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
							begin data <= 3'b000; end
						else begin data <= 3'b010; end
				end
				// grass
				
            // Sun
            else begin
					if (bg_state <= 20) begin
											if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
											else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
											//sun
											else begin data<= 3'b011; end
											//sky
					
					end
					else if (bg_state >= 21 && bg_state <= 40) begin
											if ((x_count-80)**2 + y_count**2 <= 100) begin data<=3'b110; end
											else if ((x_count-80)**2 + y_count**2 <= 169) begin data <= 3'b100; end
											//sun
											else begin data<= 3'b011; end
											//sky
					
					end
					else begin
						if (y_count >= 80) begin
											if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
													begin data <= 3'b000; end
											else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
													begin data <= 3'b000; end
											else begin data <= 3'b010; end
											end
											// grass
									/* star */	
									else if ((y_count <= star1+3 && y_count >= star1) && (x_count >= 13 && x_count <= 17)) begin
										if (y_count == star1 && (x_count == 13 || x_count == 14 || x_count == 16 ||x_count == 17)|| y_count == star1 + 2 && (x_count == 13 || x_count == 17) || y_count == star1 + 3 && x_count == 15) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									else if ((y_count <= star2+3 && y_count >= star2) && (x_count >= 34 && x_count <= 38)) begin
										if (y_count == star2 && (x_count == 34 || x_count == 35 || x_count == 37 ||x_count == 38)|| y_count == star2 + 2 && (x_count == 34 || x_count == 38) || y_count == star2 + 3 && x_count == 36) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									else if ((y_count <= star3+3 && y_count >= star3) && (x_count >= 55 && x_count <= 59)) begin
										if (y_count == star3 && (x_count == 55 || x_count == 56 || x_count == 58 ||x_count == 59)|| y_count == star3 + 2 && (x_count == 55 || x_count == 59) || y_count == star3 + 3 && x_count == 57) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									else if ((y_count <= star4+3 && y_count >= star4) && (x_count >= 80 && x_count <= 84)) begin
										if (y_count == star4 && (x_count == 80 || x_count == 81 || x_count == 83 ||x_count == 84)|| y_count == star4 + 2 && (x_count == 80 || x_count == 84) || y_count == star4 + 3 && x_count == 82) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									else if ((y_count <= star5+3 && y_count >= star5) && (x_count >= 114 && x_count <= 118)) begin
										if (y_count == star5 && (x_count == 114 || x_count == 115 || x_count == 117 ||x_count == 118)|| y_count == star5 + 2 && (x_count == 114 || x_count == 118) || y_count == star5 + 3 && x_count == 116) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									else if ((y_count <= star6+3 && y_count >= star6) && (x_count >= 134 && x_count <= 138)) begin
										if (y_count == star6 && (x_count == 134 || x_count == 135 || x_count == 137 ||x_count == 138)|| y_count == star6 + 2 && (x_count == 134 || x_count == 138) || y_count == star6 + 3 && x_count == 136) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									else if ((y_count <= star7+3 && y_count >= star7) && (x_count >= 146 && x_count <= 150)) begin
										if (y_count == star7 && (x_count == 146 || x_count == 147 || x_count == 149 ||x_count == 150)|| y_count == star7 + 2 && (x_count == 146 || x_count == 150) || y_count == star7 + 3 && x_count == 148) begin data <= 3'b000; end
										else begin data <= 3'b110; end
									end
									/* star */
									
									else begin data<= 3'b000; end
									//night sky
					
					
					
					
					end
					
				end
         end
			end
				
			else begin
				if (score_1 >= 16) begin
				//'1'
				if (x_count == 43 && (y_count >= 42 && y_count <= 45)) begin data <= 3'b000; end
				else if (x_count == 44 && (y_count >= 41 && y_count <= 45)) begin data <= 3'b000; end
				else if (x_count == 45 && (y_count >= 40 && y_count <= 45)) begin data <= 3'b000; end
				else if ((x_count >= 46 && x_count <= 51) && (y_count >= 39 && y_count <= 61)) begin data <= 3'b000; end
				//'p'
				else if ((x_count >= 57 && x_count <= 61) && (y_count >= 50 && y_count <= 71)) begin data <= 3'b000; end
				else if ((x_count >= 62 && x_count <= 64) && (y_count >= 50 && y_count <= 54 || y_count >= 57 && y_count <= 61)) begin data <= 3'b000; end
				else if ((x_count >= 65 && x_count <= 67) && (y_count >= 50 && y_count <= 61)) begin data <= 3'b000; end
				else if ((x_count == 68) && (y_count >= 51 && y_count <= 60)) begin data <= 3'b000; end
				else if ((x_count == 69) && (y_count >= 52 && y_count <= 59)) begin data <= 3'b000; end
				//'w'
				else if ((x_count == 77 || x_count == 98) && (y_count >= 50 && y_count <= 51)) begin data <= 3'b000; end
				else if ((x_count == 78 || x_count == 97) && (y_count >= 50 && y_count <= 54)) begin data <= 3'b000; end
				else if ((x_count == 79 || x_count == 96) && (y_count >= 50 && y_count <= 57)) begin data <= 3'b000; end
				else if ((x_count == 80 || x_count == 95) && (y_count >= 50 && y_count <= 60)) begin data <= 3'b000; end
				else if ((x_count == 81 || x_count == 94 || x_count == 85 || x_count == 90) && (y_count >= 51 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 82 || x_count == 93 || x_count == 84 || x_count == 91) && (y_count >= 53 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 83 || x_count == 92) && (y_count >= 55 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 86 || x_count == 89) && (y_count >= 50 && y_count <= 60)) begin data <= 3'b000; end
				else if ((x_count == 87 || x_count == 88) && (y_count >= 50 && y_count <= 56)) begin data <= 3'b000; end
				//'i'
				else if ((x_count >= 102 && x_count <= 106) && (y_count >= 50 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 102 || x_count == 106) && (y_count >= 45 && y_count <= 47)) begin data <= 3'b000; end
				else if ((x_count >= 103 && x_count <= 105) && (y_count >= 44 && y_count <= 48)) begin data <= 3'b000; end
				//'n'
				else if ((x_count == 110 || x_count == 114 || x_count >= 121 && x_count <= 123) && (y_count >= 50 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count >= 111 && x_count <= 113) && (y_count >= 49 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count >= 115 && x_count <= 120) && (y_count >= 50 && y_count <= 54)) begin data <= 3'b000; end
				else if ((x_count == 124) && (y_count >= 51 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 125) && (y_count >= 52 && y_count <= 62)) begin data <= 3'b000; end
				else if (y_count >= 80) begin
						if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
							begin data <= 3'b000; end
						else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
							begin data <= 3'b000; end
						else begin data <= 3'b010; end
				end
				// grass
				
            else if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
											else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
											//sun
											else begin data<= 3'b011; end
											//sky
				end
		
				
				
				else begin
				//'2'
				if (y_count == 39 && (x_count >= 38 && x_count <= 49)) begin data <= 3'b000; end
				else if (y_count == 40 && (x_count >= 37 && x_count <= 50)) begin data <= 3'b000; end
				else if ((y_count >= 41 && y_count <= 43 || y_count >= 58 && y_count <= 62)&& (x_count >= 36 && x_count <= 51)) begin data <= 3'b000; end
				else if ((y_count >= 44 && y_count <= 46) && (x_count >= 36 && x_count <= 40 || x_count >= 47 && x_count <= 51)) begin data <= 3'b000; end
				else if (y_count == 47 && (x_count >= 46 && x_count <= 51)) begin data <= 3'b000; end
				else if (y_count == 48 && (x_count >= 45 && x_count <= 51)) begin data <= 3'b000; end
				else if (y_count == 49 && (x_count >= 44 && x_count <= 50)) begin data <= 3'b000; end
				else if (y_count == 50 && (x_count >= 43 && x_count <= 49)) begin data <= 3'b000; end
				else if (y_count == 51 && (x_count >= 42 && x_count <= 48)) begin data <= 3'b000; end
				else if (y_count == 52 && (x_count >= 41 && x_count <= 47)) begin data <= 3'b000; end
				else if (y_count == 53 && (x_count >= 40 && x_count <= 46)) begin data <= 3'b000; end
				else if (y_count == 54 && (x_count >= 39 && x_count <= 45)) begin data <= 3'b000; end
				else if (y_count == 55 && (x_count >= 38 && x_count <= 44)) begin data <= 3'b000; end
				else if (y_count == 56 && (x_count >= 37 && x_count <= 43)) begin data <= 3'b000; end
				else if (y_count == 57 && (x_count >= 36 && x_count <= 42)) begin data <= 3'b000; end
		
				//'p'
				else if ((x_count >= 57 && x_count <= 61) && (y_count >= 50 && y_count <= 71)) begin data <= 3'b000; end
				else if ((x_count >= 62 && x_count <= 64) && (y_count >= 50 && y_count <= 54 || y_count >= 57 && y_count <= 61)) begin data <= 3'b000; end
				else if ((x_count >= 65 && x_count <= 67) && (y_count >= 50 && y_count <= 61)) begin data <= 3'b000; end
				else if ((x_count == 68) && (y_count >= 51 && y_count <= 60)) begin data <= 3'b000; end
				else if ((x_count == 69) && (y_count >= 52 && y_count <= 59)) begin data <= 3'b000; end
				//'w'
				else if ((x_count == 77 || x_count == 98) && (y_count >= 50 && y_count <= 51)) begin data <= 3'b000; end
				else if ((x_count == 78 || x_count == 97) && (y_count >= 50 && y_count <= 54)) begin data <= 3'b000; end
				else if ((x_count == 79 || x_count == 96) && (y_count >= 50 && y_count <= 57)) begin data <= 3'b000; end
				else if ((x_count == 80 || x_count == 95) && (y_count >= 50 && y_count <= 60)) begin data <= 3'b000; end
				else if ((x_count == 81 || x_count == 94 || x_count == 85 || x_count == 90) && (y_count >= 51 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 82 || x_count == 93 || x_count == 84 || x_count == 91) && (y_count >= 53 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 83 || x_count == 92) && (y_count >= 55 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 86 || x_count == 89) && (y_count >= 50 && y_count <= 60)) begin data <= 3'b000; end
				else if ((x_count == 87 || x_count == 88) && (y_count >= 50 && y_count <= 56)) begin data <= 3'b000; end
				//'i'
				else if ((x_count >= 102 && x_count <= 106) && (y_count >= 50 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 102 || x_count == 106) && (y_count >= 45 && y_count <= 47)) begin data <= 3'b000; end
				else if ((x_count >= 103 && x_count <= 105) && (y_count >= 44 && y_count <= 48)) begin data <= 3'b000; end
				//'n'
				else if ((x_count == 110 || x_count == 114 || x_count >= 121 && x_count <= 123) && (y_count >= 50 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count >= 111 && x_count <= 113) && (y_count >= 49 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count >= 115 && x_count <= 120) && (y_count >= 50 && y_count <= 54)) begin data <= 3'b000; end
				else if ((x_count == 124) && (y_count >= 51 && y_count <= 62)) begin data <= 3'b000; end
				else if ((x_count == 125) && (y_count >= 52 && y_count <= 62)) begin data <= 3'b000; end
				
				
            else if (y_count >= 80) begin
						if ((x_count == 15 && (y_count == 88 || y_count == 87))||(x_count == 38 && (y_count == 91 || y_count ==92))||(x_count == 50 && (y_count == 107 || y_count == 108))||(x_count == 62 && (y_count == 94 || y_count == 95))||(x_count == 75 && (y_count == 88 || y_count == 87))||(x_count == 76 && (y_count == 111 || y_count == 112))||(x_count == 86 && (y_count == 100 || y_count == 101))||(x_count == 97 && (y_count == 109 || y_count == 108))||(x_count == 103 && (y_count == 93 || y_count == 94))||(x_count == 113 && (y_count == 102 || y_count == 101))||(x_count == 126 && (y_count == 90 || y_count == 91))||(x_count == 145 && (y_count == 88 || y_count == 89)))
							begin data <= 3'b000; end
						else if (y_count==86 && x_count == grass1 || y_count==90 && x_count == grass2 || y_count==106 && x_count == grass3 || y_count==93 && x_count == grass4 || y_count==86 && x_count == grass5 || y_count==110 && x_count == grass6 || y_count==99 && x_count == grass7 || y_count==107 && x_count == grass8 || y_count==92 && x_count == grass9 || y_count==100 && x_count == grass10 || y_count==89 && x_count == grass11 || y_count==87 && x_count == grass12 )
							begin data <= 3'b000; end
						else begin data <= 3'b010; end
				end
				// grass
				
            else if ((x_count-157)**2 + (y_count-3)**2 <= 100) begin data<=3'b110; end
											else if ((x_count-157)**2 + (y_count-3)**2 <= 169) begin data <= 3'b100; end
											//sun
											else begin data<= 3'b011; end
											//sky
				end
		
			end
			end
		end
      else begin
         wr <= 1'b0;
         data <= 3'b000;
      end
   end
   assign addr = {y_count, x_count};
endmodule


   