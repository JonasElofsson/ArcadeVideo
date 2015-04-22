module TestScreen(clk, VideoActive, line, pixel, R, G, B, NumberOfpixels, pixelclk, SPI_A, SPI_D, SPI_W, RAM_D, RAM_A, RAM_CS, RAM_OE, RAM_WR, TestActive, probe, frameclk, SOUND_PWM, Data_to_send);

output reg[7:0] Data_to_send;

output reg SOUND_PWM = 0;
input wire frameclk;
output reg probe = 0;
input wire clk;
input wire VideoActive;
input wire[8:0] line;
input wire[9:0] pixel;
output reg[7:0] R;
output reg[7:0] G;
output reg[7:0] B;
input wire pixelclk;

input wire[19:0] SPI_A;
input wire[7:0] SPI_D;
input wire SPI_W;

reg frameclk_c = 0;
reg [7:0]RAM_D_out = 8'h00;
reg RAM_D_dir = 1;
inout [7:0]RAM_D;
assign  RAM_D = (RAM_D_dir) ? 8'bz : RAM_D_out;

output reg[18:0] RAM_A = 0;
output reg RAM_CS = 0;
output reg RAM_OE = 0;
output reg RAM_WR = 1;

output reg[9:0] NumberOfpixels = 10'd320;

input wire TestActive;

reg SPI_GOT_DATA = 0;
reg [7:0]RGB_NEEDS_DATA = 8'b00000000;
reg[7:0] Bufferedpixel = 8'h00;

reg[7:0] State = 8'h00;

reg[8:0] L1_X_OFFSET = 9'b000000000;
reg[7:0] L1_Y_OFFSET = 8'b00000000;
reg[8:0] L2_X_OFFSET = 9'b000000000;
reg[7:0] L2_Y_OFFSET = 8'b00000000;
reg[8:0] L3_X_OFFSET = 9'b000000000;
reg[7:0] L3_Y_OFFSET = 8'b00000000;

reg[8:0] L1_X_TOPLEFT = 9'b000000000;
reg[7:0] L1_Y_TOPLEFT = 8'b000000000;
reg[8:0] L1_X_BOTTOMRIGHT = 9'd320;
reg[7:0] L1_Y_BOTTOMRIGHT = 8'd240;
reg[8:0] L2_X_TOPLEFT = 9'b000000000;
reg[7:0] L2_Y_TOPLEFT = 8'b000000000;
reg[8:0] L2_X_BOTTOMRIGHT = 9'd320;
reg[7:0] L2_Y_BOTTOMRIGHT = 8'd240;
reg[8:0] L3_X_TOPLEFT = 9'b000000000;
reg[7:0] L3_Y_TOPLEFT = 8'b000000000;
reg[8:0] L3_X_BOTTOMRIGHT = 9'd320;
reg[7:0] L3_Y_BOTTOMRIGHT = 8'd240;




reg L1_ACTIVE = 1;
reg L2_ACTIVE = 1;
reg L3_ACTIVE = 1;

reg [7:0]BG_COLOR = 8'h00;

reg [3:0]SpriteConfigAdr = 4'h0;
reg [7:0]SpriteConfigData = 8'h00;

wire [18:0]PixelWantedAddress;
wire PixelDataWanted;
wire [7:0]SpritePixel;
wire [7:0]P_Databus_ts;
assign P_Databus_ts = RAM_D;

reg [31:0]SpriteConfigWR = 0;
reg [31:0]PixelWrite = 0;
reg [31:0]PixelWantedAddress_E = 0;
wire [31:0]P_WANTED;
reg [31:0]PixelOut_E = 0;
wire [31:0]GotPixel;

reg [1:0]SpriteLayer[28:0];
reg [7:0]SpriteShape[28:0];
reg [14:0]SpritePixelCounter = 15'b111111111111111;
wire [14:0]SpritePixelCounter_1;
wire [14:0]SpritePixelCounter_2;
assign SpritePixelCounter_1 = SpritePixelCounter - 1;
assign SpritePixelCounter_2 = SpritePixelCounter - 2;

wire [19:0]SpritePixelAddress;
assign SpritePixelAddress = {2'b00, SpriteShape[SpritePixelCounter[14:10]], SpritePixelCounter[9:0]};
reg [9:0]SpriteWriteAddress = 0;

Sprite Sprite_0(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[0]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[0]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[0]), .GOT_PIXEL(GotPixel[0]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_1(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[1]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[1]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[1]), .GOT_PIXEL(GotPixel[1]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_2(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[2]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[2]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[2]), .GOT_PIXEL(GotPixel[2]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_3(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[3]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[3]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[3]), .GOT_PIXEL(GotPixel[3]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_4(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[4]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[4]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[4]), .GOT_PIXEL(GotPixel[4]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_5(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[5]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[5]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[5]), .GOT_PIXEL(GotPixel[5]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_6(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[6]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[6]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[6]), .GOT_PIXEL(GotPixel[6]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_7(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[7]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[7]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[7]), .GOT_PIXEL(GotPixel[7]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_8(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[8]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[8]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[8]), .GOT_PIXEL(GotPixel[8]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_9(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[9]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[9]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[9]), .GOT_PIXEL(GotPixel[9]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_10(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[10]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[10]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[10]), .GOT_PIXEL(GotPixel[10]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_11(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[11]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[11]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[11]), .GOT_PIXEL(GotPixel[11]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_12(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[12]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[12]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[12]), .GOT_PIXEL(GotPixel[12]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_13(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[13]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[13]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[13]), .GOT_PIXEL(GotPixel[13]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_14(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[14]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[14]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[14]), .GOT_PIXEL(GotPixel[14]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_15(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[15]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[15]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[15]), .GOT_PIXEL(GotPixel[15]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_16(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[16]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[16]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[16]), .GOT_PIXEL(GotPixel[16]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_17(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[17]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[17]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[17]), .GOT_PIXEL(GotPixel[17]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_18(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[18]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[18]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[18]), .GOT_PIXEL(GotPixel[18]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_19(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[19]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[19]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[19]), .GOT_PIXEL(GotPixel[19]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_20(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[20]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[20]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[20]), .GOT_PIXEL(GotPixel[20]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_21(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[21]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[21]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[21]), .GOT_PIXEL(GotPixel[21]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_22(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[22]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[22]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[22]), .GOT_PIXEL(GotPixel[22]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_23(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[23]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[23]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[23]), .GOT_PIXEL(GotPixel[23]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_24(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[24]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[24]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[24]), .GOT_PIXEL(GotPixel[24]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_25(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[25]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[25]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[25]), .GOT_PIXEL(GotPixel[25]), 
					.clk(clk), .NEW_FRAME(frameclk));

Sprite Sprite_26(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[26]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[26]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[26]), .GOT_PIXEL(GotPixel[26]), 
					.clk(clk), .NEW_FRAME(frameclk));

/*Sprite Sprite_27(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[27]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[27]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[27]), .GOT_PIXEL(GotPixel[27]), 
					.clk(clk), .NEW_FRAME(frameclk));
*/
/*Sprite Sprite_28(.line(line), .pixel(pixel), .C_ADR(SpriteConfigAdr), 
					.C_DATA(SpriteConfigData), .C_WR(SpriteConfigWR[28]), .P_DATA(P_Databus_ts),
					.P_WR(PixelWrite[28]), .P_ADDRESS(SpriteWriteAddress), 
					.PIXEL_OUT(SpritePixel), .PIXEL_OUT_E(PixelOut_E[28]), .GOT_PIXEL(GotPixel[28]), 
					.clk(clk), .NEW_FRAME(frameclk));
*/
reg [7:0] GeneratedPixel = 0;
reg NewPixelAvailable = 0;
reg ColorRAM_W = 0;

reg SPI_GOT_DATA_B = 0;

wire [7:0]ColorPixel;

reg [3:0]ColorState = 0;

reg [7:0]Red = 0;
reg [7:0]Green = 0;
reg [7:0]Blue = 0;

reg [9:0]ColorRamReadAddress = 0;

reg ShowTestImage = 1;

RAM_1024B	RAM (
	.clock ( clk ),
	.data ( SPI_D ),
	.rdaddress ( ColorRamReadAddress ),
	.wraddress ( SPI_A[9:0] ),
	.wren ( ColorRAM_W),
	.q ( ColorPixel )
	);

reg [10:0]SoundRamRead = 0;
reg [10:0]SoundRamWrite = 0;
reg WriteSound = 0;
reg [7:0]SoundCounter = 0;
wire [7:0]SoundData;

wire [10:0]SoundBytesLeft;
assign SoundBytesLeft = SoundRamWrite - SoundRamRead;

RAM_2048B	SoundRAM (
	.clock ( clk ),
	.data ( SPI_D ),
	.rdaddress ( SoundRamRead ),
	.wraddress ( SoundRamWrite ),
	.wren (WriteSound),
	.q ( SoundData )
	);

reg [7:0]SampleSpeed = 8'd7; //Default to 44kHz
reg [7:0]SampleSpeedCounter = 0;
	
always @(posedge clk)
begin
	if(SoundCounter >= SoundData)
	begin
		SOUND_PWM <= 1;
	end
	else
	begin
		SOUND_PWM <= 0;
	end
	
	if((SoundRamWrite != SoundRamRead) && (SoundCounter == 8'hFF))
	begin
		SampleSpeedCounter <= SampleSpeedCounter + 1;
		if(SampleSpeedCounter == SampleSpeed)
		begin
			SoundRamRead <= SoundRamRead + 1;
			SampleSpeedCounter <= 0;
		end
	end
	
	SoundCounter <= SoundCounter + 1;
	Data_to_send <= SoundBytesLeft[10:3];
end

always @(posedge clk)
begin
	WriteSound <= 0;
	if(SPI_W)
	begin
		if(SPI_A[19:12] == 8'h88)
		begin
			WriteSound <= 1;
			SoundRamWrite <= SoundRamWrite + 1;
		end
	end
end
	
	
always @(posedge clk)
begin
	case(ColorState)
	4'h0:
	begin	
		if(NewPixelAvailable)
		begin
			ColorState <= 4'h1;
		end
	end
	
	4'h1:
	begin
		ColorRamReadAddress <= {GeneratedPixel, 2'b10}; //Red
		ColorState <= 4'h2;
	end
	
	4'h2:
	begin
		ColorRamReadAddress <= {GeneratedPixel, 2'b01}; //Green
		ColorState <= 4'h3;
	end
	
	4'h3:
	begin
		ColorRamReadAddress <= {GeneratedPixel, 2'b00}; //Blue
		ColorState <= 4'h4;
	end
	4'h4:
	begin
		Red <= ColorPixel;
		ColorState <= 4'h5;
	end
	4'h5:
	begin
		Green <= ColorPixel;
		ColorState <= 4'h6;
	end
	4'h6:
	begin
		Blue <= ColorPixel;
		ColorState <= 4'h7;
	end
	4'h7:
	begin
			R <= Red;
			G <= Green;
			B <= Blue;
			ColorRamReadAddress <= 0;
			ColorState <= 4'h0;
	end
	default:
		ColorState <= 4'h0;
	endcase
	
	if(!VideoActive)
	begin
		R <= 0;
		G <= 0;
		B <= 0;
	end	
	
	if(VideoActive && (TestActive || ShowTestImage))
	begin
		R <= 0;
		G <= 0;
		B <= 0;
		if(((line + 24) & 9'b000011110) == 0) //Horizontal lines
		begin
			R <= 255;
			G <= 255;
			B <= 255;
		end
		else if(((pixel + 1) & 10'b0000011110) == 0) //Vertical lines
		begin
			R <= 255;
			G <= 255;
			B <= 255;
		end

		if((line > 44) && (line < 69))
		begin
			if((pixel >= 32) && (pixel <= 32 + 255))
			begin
				R <= (255 - (pixel - 32));
				G <= 0;
				B <= 0;
			end
		end

		if((line > 108) && (line < 133))
		begin
			if((pixel >= 32) && (pixel <= 32 + 255))
			begin
				G <= (255 - (pixel - 32));
				R <= 0;
				B <= 0;
			end
		end
		
		if((line > 172) && (line < 197))
		begin
			if((pixel >= 32) && (pixel <= 32 + 255))
			begin
				B <= (255 - (pixel - 32));
				G <= 0;
				R <= 0;
			end
		end
	end
end					
					
always @(posedge clk)
begin
	NumberOfpixels <= 10'd320;
	RGB_NEEDS_DATA <= {RGB_NEEDS_DATA[6:0], RGB_NEEDS_DATA[0]};
	frameclk_c <= frameclk;
	NewPixelAvailable <= 0;
	ColorRAM_W <= 0;
	
	if(frameclk != frameclk_c)
	begin
		SpritePixelCounter <= 0;
	end
		
	SpriteConfigWR <= 0;

	if(VideoActive)
	begin
		if(pixelclk)
		begin
			GeneratedPixel <= Bufferedpixel;
			NewPixelAvailable <= 1;
			RGB_NEEDS_DATA[0] <= 1;
		end
	end
	else
	begin
		Bufferedpixel <= 0;
		GeneratedPixel <= 0;
	end
	
	if(SPI_W)
	begin
		SPI_GOT_DATA <= 1;
	end

	case(State)
	8'h00:
	begin
		probe <= 0;
		if(RGB_NEEDS_DATA[4]) //Get a new pixel, delayed 1 cycle to let the sprites work their magic
		begin //At the next clock cycle, adress will be put on the RAM address pins
			RAM_A <= (((line + L1_Y_OFFSET) & 255) << 9) + ((pixel + L1_X_OFFSET) & 511) + 20'h60000;
			State <= 8'h20;
			RAM_OE <= 0;
			RGB_NEEDS_DATA <= 0;
			PixelOut_E <= 0;
			
			if(GotPixel[0] && (SpriteLayer[0] == 2'b00)) PixelOut_E[0] <= 1;
			else if(GotPixel[1] && (SpriteLayer[1] == 2'b00)) PixelOut_E[1] <= 1;
			else if(GotPixel[2] && (SpriteLayer[2] == 2'b00)) PixelOut_E[2] <= 1;
			else if(GotPixel[3] && (SpriteLayer[3] == 2'b00)) PixelOut_E[3] <= 1;
			else if(GotPixel[4] && (SpriteLayer[4] == 2'b00)) PixelOut_E[4] <= 1;
			else if(GotPixel[5] && (SpriteLayer[5] == 2'b00)) PixelOut_E[5] <= 1;
			else if(GotPixel[6] && (SpriteLayer[6] == 2'b00)) PixelOut_E[6] <= 1;
			else if(GotPixel[7] && (SpriteLayer[7] == 2'b00)) PixelOut_E[7] <= 1;
			else if(GotPixel[8] && (SpriteLayer[8] == 2'b00)) PixelOut_E[8] <= 1;
			else if(GotPixel[9] && (SpriteLayer[9] == 2'b00)) PixelOut_E[9] <= 1;
			else if(GotPixel[10] && (SpriteLayer[10] == 2'b00)) PixelOut_E[10] <= 1;
			else if(GotPixel[11] && (SpriteLayer[11] == 2'b00)) PixelOut_E[11] <= 1;
			else if(GotPixel[12] && (SpriteLayer[12] == 2'b00)) PixelOut_E[12] <= 1;
			else if(GotPixel[13] && (SpriteLayer[13] == 2'b00)) PixelOut_E[13] <= 1;
			else if(GotPixel[14] && (SpriteLayer[14] == 2'b00)) PixelOut_E[14] <= 1;
			else if(GotPixel[15] && (SpriteLayer[15] == 2'b00)) PixelOut_E[15] <= 1;
			else if(GotPixel[16] && (SpriteLayer[16] == 2'b00)) PixelOut_E[16] <= 1;
			else if(GotPixel[17] && (SpriteLayer[17] == 2'b00)) PixelOut_E[17] <= 1;
			else if(GotPixel[18] && (SpriteLayer[18] == 2'b00)) PixelOut_E[18] <= 1;
			else if(GotPixel[19] && (SpriteLayer[19] == 2'b00)) PixelOut_E[19] <= 1;
			else if(GotPixel[20] && (SpriteLayer[20] == 2'b00)) PixelOut_E[20] <= 1;
			else if(GotPixel[21] && (SpriteLayer[21] == 2'b00)) PixelOut_E[21] <= 1;
			else if(GotPixel[22] && (SpriteLayer[22] == 2'b00)) PixelOut_E[22] <= 1;
			else if(GotPixel[23] && (SpriteLayer[23] == 2'b00)) PixelOut_E[23] <= 1;
			else if(GotPixel[24] && (SpriteLayer[24] == 2'b00)) PixelOut_E[24] <= 1;
			else if(GotPixel[25] && (SpriteLayer[25] == 2'b00)) PixelOut_E[25] <= 1;
			else if(GotPixel[26] && (SpriteLayer[26] == 2'b00)) PixelOut_E[26] <= 1;
			else if(GotPixel[27] && (SpriteLayer[27] == 2'b00)) PixelOut_E[27] <= 1;
			else if(GotPixel[28] && (SpriteLayer[28] == 2'b00)) PixelOut_E[28] <= 1;
		end
		else if(SPI_GOT_DATA)  //Write the SPI byte
		begin
			SPI_GOT_DATA <= 0;
			if((SPI_A >= 20'h80000) && (SPI_A < 20'h80100))
			begin
				case(SPI_A[7:0])
				8'h0:
					L1_X_OFFSET[7:0] <= SPI_D;
				8'h1:
					L1_X_OFFSET[8] <= SPI_D[0];
				8'h2:
					L1_Y_OFFSET <= SPI_D;
				8'h3:
					L2_X_OFFSET[7:0] <= SPI_D;
				8'h4:
					L2_X_OFFSET[8] <= SPI_D[0];
				8'h5:
					L2_Y_OFFSET <= SPI_D;
				8'h6:
					L3_X_OFFSET[7:0] <= SPI_D;
				8'h7:
					L3_X_OFFSET[8] <= SPI_D[0];
				8'h8:
					L3_Y_OFFSET <= SPI_D;
				8'h9:
				begin
					L1_ACTIVE <= SPI_D[0];
					L2_ACTIVE <= SPI_D[1];
					L3_ACTIVE <= SPI_D[2];
					ShowTestImage <= SPI_D[3];
				end
				8'hA:
					BG_COLOR <= SPI_D;
				8'h10:
					L1_X_TOPLEFT[7:0] <= SPI_D;
				8'h11:
					L1_X_TOPLEFT[8] <= SPI_D[0];
				8'h12:
					L1_Y_TOPLEFT <= SPI_D;
				8'h13:
					L1_X_BOTTOMRIGHT[7:0] <= SPI_D;
				8'h14:
					L1_X_BOTTOMRIGHT[8] <= SPI_D[0];
				8'h15:
					L1_Y_BOTTOMRIGHT <= SPI_D;
					
				8'h18:
					L2_X_TOPLEFT[7:0] <= SPI_D;
				8'h19:
					L2_X_TOPLEFT[8] <= SPI_D[0];
				8'h1A:
					L2_Y_TOPLEFT <= SPI_D;
				8'h1B:
					L2_X_BOTTOMRIGHT[7:0] <= SPI_D;
				8'h1C:
					L2_X_BOTTOMRIGHT[8] <= SPI_D[0];
				8'h1D:
					L2_Y_BOTTOMRIGHT <= SPI_D;
				
				8'h20:
					L3_X_TOPLEFT[7:0] <= SPI_D;
				8'h21:
					L3_X_TOPLEFT[8] <= SPI_D[0];
				8'h22:
					L3_Y_TOPLEFT <= SPI_D;
				8'h23:
					L3_X_BOTTOMRIGHT[7:0] <= SPI_D;
				8'h24:
					L3_X_BOTTOMRIGHT[8] <= SPI_D[0];
				8'h25:
					L3_Y_BOTTOMRIGHT <= SPI_D;

				endcase
				State <= 8'h00;
			end
			else if(SPI_A >= 20'h81000 && SPI_A < 20'h82000)
			begin
				if(SPI_A[3:0] == 4'b0011) //Sprite shape....
				begin
					SpriteShape[SPI_A[9:4]] <= SPI_D;
				end
				else if (SPI_A[3:0] == 4'b0100) //Sprite layer
				begin
					SpriteLayer[SPI_A[9:4]] <= SPI_D[1:0];
				end
				else
				begin					
					SpriteConfigAdr <= SPI_A[3:0];
					SpriteConfigData <= SPI_D;
					SpriteConfigWR[SPI_A[9:4]] <= 1;
				end
				State <= 8'h00;
			end
			else if(SPI_A >= 20'h82000 && SPI_A < 20'h83000)
			begin
				ColorRAM_W <= 1;
				State <= 8'h00;
			end
			else if(SPI_A < 20'h80000)
			begin
				RAM_A <= SPI_A[18:0];
				RAM_OE <= 1;
				State <= 8'h10;
			end
		end
		else if(!SpritePixelCounter)
		begin
			State <= 8'h30; //Time to update sprites!
		end
	end
	
	8'h10:
	begin
		RAM_D_dir <= 0;
		RAM_D_out <= SPI_D;
		RAM_WR <= 0;
		State <= 8'h11;
	end
	8'h11:
	begin
	
		RAM_WR <= 1;
		State <= 8'h12;
	end
	8'h12:
	begin
		RAM_D_dir <= 1;
		RAM_OE <= 0;
		State <= 8'h00;
	end

	8'h20:  //Get pixel for RGB output
	begin //Now the first address in on the adress pins, but we need to wait another cycle for the data
			//But set the next address on the bus so we can use it after the current one. =)
		if(PixelOut_E)
		begin
			Bufferedpixel <= SpritePixel;
			State <= 8'h00;
		end
		else
		begin
			RAM_A <= (((line + L2_Y_OFFSET) & 255) << 9) + ((pixel + L2_X_OFFSET) & 511) + 20'h40000;
			State <= 8'h21;

			PixelOut_E <= 0;
			
			if(GotPixel[0] && (SpriteLayer[0] == 2'b01)) PixelOut_E[0] <= 1;
			else if(GotPixel[1] && (SpriteLayer[1] == 2'b01)) PixelOut_E[1] <= 1;
			else if(GotPixel[2] && (SpriteLayer[2] == 2'b01)) PixelOut_E[2] <= 1;
			else if(GotPixel[3] && (SpriteLayer[3] == 2'b01)) PixelOut_E[3] <= 1;
			else if(GotPixel[4] && (SpriteLayer[4] == 2'b01)) PixelOut_E[4] <= 1;
			else if(GotPixel[5] && (SpriteLayer[5] == 2'b01)) PixelOut_E[5] <= 1;
			else if(GotPixel[6] && (SpriteLayer[6] == 2'b01)) PixelOut_E[6] <= 1;
			else if(GotPixel[7] && (SpriteLayer[7] == 2'b01)) PixelOut_E[7] <= 1;
			else if(GotPixel[8] && (SpriteLayer[8] == 2'b01)) PixelOut_E[8] <= 1;
			else if(GotPixel[9] && (SpriteLayer[9] == 2'b01)) PixelOut_E[9] <= 1;
			else if(GotPixel[10] && (SpriteLayer[10] == 2'b01)) PixelOut_E[10] <= 1;
			else if(GotPixel[11] && (SpriteLayer[11] == 2'b01)) PixelOut_E[11] <= 1;
			else if(GotPixel[12] && (SpriteLayer[12] == 2'b01)) PixelOut_E[12] <= 1;
			else if(GotPixel[13] && (SpriteLayer[13] == 2'b01)) PixelOut_E[13] <= 1;
			else if(GotPixel[14] && (SpriteLayer[14] == 2'b01)) PixelOut_E[14] <= 1;
			else if(GotPixel[15] && (SpriteLayer[15] == 2'b01)) PixelOut_E[15] <= 1;
			else if(GotPixel[16] && (SpriteLayer[16] == 2'b01)) PixelOut_E[16] <= 1;
			else if(GotPixel[17] && (SpriteLayer[17] == 2'b01)) PixelOut_E[17] <= 1;
			else if(GotPixel[18] && (SpriteLayer[18] == 2'b01)) PixelOut_E[18] <= 1;
			else if(GotPixel[19] && (SpriteLayer[19] == 2'b01)) PixelOut_E[19] <= 1;
			else if(GotPixel[20] && (SpriteLayer[20] == 2'b01)) PixelOut_E[20] <= 1;
			else if(GotPixel[21] && (SpriteLayer[21] == 2'b01)) PixelOut_E[21] <= 1;
			else if(GotPixel[22] && (SpriteLayer[22] == 2'b01)) PixelOut_E[22] <= 1;
			else if(GotPixel[23] && (SpriteLayer[23] == 2'b01)) PixelOut_E[23] <= 1;
			else if(GotPixel[24] && (SpriteLayer[24] == 2'b01)) PixelOut_E[24] <= 1;
			else if(GotPixel[25] && (SpriteLayer[25] == 2'b01)) PixelOut_E[25] <= 1;
			else if(GotPixel[26] && (SpriteLayer[26] == 2'b01)) PixelOut_E[26] <= 1;
			else if(GotPixel[27] && (SpriteLayer[27] == 2'b01)) PixelOut_E[27] <= 1;
			else if(GotPixel[28] && (SpriteLayer[28] == 2'b01)) PixelOut_E[28] <= 1;

		end
	end
	
	8'h21:  //Get pixel for RGB output
	begin //Now the second address in on the adress pins.
			
		if((RAM_D != 8'h00) && (L1_ACTIVE) && (pixel >= L1_X_TOPLEFT) && (pixel <= L1_X_BOTTOMRIGHT) && (line >= L1_Y_TOPLEFT) && (line <= L1_Y_BOTTOMRIGHT))
		begin
			Bufferedpixel <= RAM_D;
			State <= 8'h00;
		end
		else if(PixelOut_E)
		begin
			Bufferedpixel <= SpritePixel;
			State <= 8'h00;
		end
		else
		begin
			RAM_A <= (((line + L3_Y_OFFSET) & 255) << 9) + ((pixel + L3_X_OFFSET) & 511) + 20'h20000;
			State <= 8'h22;
			
			PixelOut_E <= 0;
			
			if(GotPixel[0] && (SpriteLayer[0] == 2'b10)) PixelOut_E[0] <= 1;
			else if(GotPixel[1] && (SpriteLayer[1] == 2'b10)) PixelOut_E[1] <= 1;
			else if(GotPixel[2] && (SpriteLayer[2] == 2'b10)) PixelOut_E[2] <= 1;
			else if(GotPixel[3] && (SpriteLayer[3] == 2'b10)) PixelOut_E[3] <= 1;
			else if(GotPixel[4] && (SpriteLayer[4] == 2'b10)) PixelOut_E[4] <= 1;
			else if(GotPixel[5] && (SpriteLayer[5] == 2'b10)) PixelOut_E[5] <= 1;
			else if(GotPixel[6] && (SpriteLayer[6] == 2'b10)) PixelOut_E[6] <= 1;
			else if(GotPixel[7] && (SpriteLayer[7] == 2'b10)) PixelOut_E[7] <= 1;
			else if(GotPixel[8] && (SpriteLayer[8] == 2'b10)) PixelOut_E[8] <= 1;
			else if(GotPixel[9] && (SpriteLayer[9] == 2'b10)) PixelOut_E[9] <= 1;
			else if(GotPixel[10] && (SpriteLayer[10] == 2'b10)) PixelOut_E[10] <= 1;
			else if(GotPixel[11] && (SpriteLayer[11] == 2'b10)) PixelOut_E[11] <= 1;
			else if(GotPixel[12] && (SpriteLayer[12] == 2'b10)) PixelOut_E[12] <= 1;
			else if(GotPixel[13] && (SpriteLayer[13] == 2'b10)) PixelOut_E[13] <= 1;
			else if(GotPixel[14] && (SpriteLayer[14] == 2'b10)) PixelOut_E[14] <= 1;
			else if(GotPixel[15] && (SpriteLayer[15] == 2'b10)) PixelOut_E[15] <= 1;
			else if(GotPixel[16] && (SpriteLayer[16] == 2'b10)) PixelOut_E[16] <= 1;
			else if(GotPixel[17] && (SpriteLayer[17] == 2'b10)) PixelOut_E[17] <= 1;
			else if(GotPixel[18] && (SpriteLayer[18] == 2'b10)) PixelOut_E[18] <= 1;
			else if(GotPixel[19] && (SpriteLayer[19] == 2'b10)) PixelOut_E[19] <= 1;
			else if(GotPixel[20] && (SpriteLayer[20] == 2'b10)) PixelOut_E[20] <= 1;
			else if(GotPixel[21] && (SpriteLayer[21] == 2'b10)) PixelOut_E[21] <= 1;
			else if(GotPixel[22] && (SpriteLayer[22] == 2'b10)) PixelOut_E[22] <= 1;
			else if(GotPixel[23] && (SpriteLayer[23] == 2'b10)) PixelOut_E[23] <= 1;
			else if(GotPixel[24] && (SpriteLayer[24] == 2'b10)) PixelOut_E[24] <= 1;
			else if(GotPixel[25] && (SpriteLayer[25] == 2'b10)) PixelOut_E[25] <= 1;
			else if(GotPixel[26] && (SpriteLayer[26] == 2'b10)) PixelOut_E[26] <= 1;
			else if(GotPixel[27] && (SpriteLayer[27] == 2'b10)) PixelOut_E[27] <= 1;
			else if(GotPixel[28] && (SpriteLayer[28] == 2'b10)) PixelOut_E[28] <= 1;
		end
	end
	8'h22:
	begin
		if((RAM_D != 8'h00) && (L2_ACTIVE) && (pixel >= L2_X_TOPLEFT) && (pixel <= L2_X_BOTTOMRIGHT) && (line >= L2_Y_TOPLEFT) && (line <= L2_Y_BOTTOMRIGHT))
		begin
			Bufferedpixel <= RAM_D;
			State <= 8'h00;
		end
		else if(PixelOut_E)
		begin
			Bufferedpixel <= SpritePixel;
			State <= 8'h00;
		end
		else
		begin
			State <= 8'h23;

			PixelOut_E <= 0;
			
			if(GotPixel[0] && (SpriteLayer[0] == 2'b11)) PixelOut_E[0] <= 1;
			else if(GotPixel[1] && (SpriteLayer[1] == 2'b11)) PixelOut_E[1] <= 1;
			else if(GotPixel[2] && (SpriteLayer[2] == 2'b11)) PixelOut_E[2] <= 1;
			else if(GotPixel[3] && (SpriteLayer[3] == 2'b11)) PixelOut_E[3] <= 1;
			else if(GotPixel[4] && (SpriteLayer[4] == 2'b11)) PixelOut_E[4] <= 1;
			else if(GotPixel[5] && (SpriteLayer[5] == 2'b11)) PixelOut_E[5] <= 1;
			else if(GotPixel[6] && (SpriteLayer[6] == 2'b11)) PixelOut_E[6] <= 1;
			else if(GotPixel[7] && (SpriteLayer[7] == 2'b11)) PixelOut_E[7] <= 1;
			else if(GotPixel[8] && (SpriteLayer[8] == 2'b11)) PixelOut_E[8] <= 1;
			else if(GotPixel[9] && (SpriteLayer[9] == 2'b11)) PixelOut_E[9] <= 1;
			else if(GotPixel[10] && (SpriteLayer[10] == 2'b11)) PixelOut_E[10] <= 1;
			else if(GotPixel[11] && (SpriteLayer[11] == 2'b11)) PixelOut_E[11] <= 1;
			else if(GotPixel[12] && (SpriteLayer[12] == 2'b11)) PixelOut_E[12] <= 1;
			else if(GotPixel[13] && (SpriteLayer[13] == 2'b11)) PixelOut_E[13] <= 1;
			else if(GotPixel[14] && (SpriteLayer[14] == 2'b11)) PixelOut_E[14] <= 1;
			else if(GotPixel[15] && (SpriteLayer[15] == 2'b11)) PixelOut_E[15] <= 1;
			else if(GotPixel[16] && (SpriteLayer[16] == 2'b11)) PixelOut_E[16] <= 1;
			else if(GotPixel[17] && (SpriteLayer[17] == 2'b11)) PixelOut_E[17] <= 1;
			else if(GotPixel[18] && (SpriteLayer[18] == 2'b11)) PixelOut_E[18] <= 1;
			else if(GotPixel[19] && (SpriteLayer[19] == 2'b11)) PixelOut_E[19] <= 1;
			else if(GotPixel[20] && (SpriteLayer[20] == 2'b11)) PixelOut_E[20] <= 1;
			else if(GotPixel[21] && (SpriteLayer[21] == 2'b11)) PixelOut_E[21] <= 1;
			else if(GotPixel[22] && (SpriteLayer[22] == 2'b11)) PixelOut_E[22] <= 1;
			else if(GotPixel[23] && (SpriteLayer[23] == 2'b11)) PixelOut_E[23] <= 1;
			else if(GotPixel[24] && (SpriteLayer[24] == 2'b11)) PixelOut_E[24] <= 1;
			else if(GotPixel[25] && (SpriteLayer[25] == 2'b11)) PixelOut_E[25] <= 1;
			else if(GotPixel[26] && (SpriteLayer[26] == 2'b11)) PixelOut_E[26] <= 1;
			else if(GotPixel[27] && (SpriteLayer[27] == 2'b11)) PixelOut_E[27] <= 1;
			else if(GotPixel[28] && (SpriteLayer[28] == 2'b11)) PixelOut_E[28] <= 1;
		end
	end
	8'h23:
	begin
		//PixelOut_E = 0;
		
		if((RAM_D != 8'h00) && (L3_ACTIVE) && (pixel >= L3_X_TOPLEFT) && (pixel <= L3_X_BOTTOMRIGHT) && (line >= L3_Y_TOPLEFT) && (line <= L3_Y_BOTTOMRIGHT))
		begin
			Bufferedpixel <= RAM_D;
		end
		else if(PixelOut_E)
		begin
			Bufferedpixel <= SpritePixel;
			State <= 8'h00;
		end
		else
		begin
			Bufferedpixel <= BG_COLOR;
		end
		State <= 8'h00;
	end
	
	
	8'h30:
	//Update sprites. We do this at the start of every frame, before any videolines are painted.
	//Unfortunately we have to take care of SPI data as well. Otherwise this would be a walk
	//in the park. Now it becomes a little more complicated....
	//First we send an address to the RAM.
	begin
		probe <= 1;
		RAM_A <= SpritePixelAddress;
		State <= 8'h31;
		SpritePixelCounter <= SpritePixelCounter + 1;
	end
	
	8'h31:
	//Now the first adress is at the RAM pins, but the RAM needs another cycle to bring us the data.
	//This does not stop us from sending another adress. =) It will be clocked to the RAM adress pins
	//at the same time as we read the first byte of data.
	begin
		probe <= 1;
		RAM_A <= SpritePixelAddress;
		State <= 8'h32;
		SpritePixelCounter <= SpritePixelCounter + 1;
	end
	
	8'h32:
	//Now we have our first byte of data. Write it to the sprite! The data and address
	//buses are already connected so we only need to make a write signal to the correct sprite.
	begin
		probe <= 1;
		RAM_A <= SpritePixelAddress;
		State <= 8'h32;
		SpritePixelCounter <= SpritePixelCounter + 1;
		PixelWrite <= 0;
		PixelWrite[SpritePixelCounter_1[14:10]] <= 1;
		SpriteWriteAddress <= SpritePixelCounter_1[9:0];
		SPI_GOT_DATA_B <= SPI_GOT_DATA;
		if(SPI_GOT_DATA)
		begin
			if((SPI_A >= 20'h80000) && (SPI_A < 20'h80100))
			begin
				SPI_GOT_DATA <= 0;
				case(SPI_A[7:0])
				8'h0:
					L1_X_OFFSET[7:0] <= SPI_D;
				8'h1:
					L1_X_OFFSET[8] <= SPI_D[0];
				8'h2:
					L1_Y_OFFSET <= SPI_D;
				8'h3:
					L2_X_OFFSET[7:0] <= SPI_D;
				8'h4:
					L2_X_OFFSET[8] <= SPI_D[0];
				8'h5:
					L2_Y_OFFSET <= SPI_D;
				8'h6:
					L3_X_OFFSET[7:0] <= SPI_D;
				8'h7:
					L3_X_OFFSET[8] <= SPI_D[0];
				8'h8:
					L3_Y_OFFSET <= SPI_D;
				8'h9:
				begin
					L1_ACTIVE <= SPI_D[0];
					L2_ACTIVE <= SPI_D[1];
					L3_ACTIVE <= SPI_D[2];
					ShowTestImage <= SPI_D[3];
				end
				8'hA:
					BG_COLOR <= SPI_D;
								8'h10:
					L1_X_TOPLEFT[7:0] <= SPI_D;
				8'h11:
					L1_X_TOPLEFT[8] <= SPI_D[0];
				8'h12:
					L1_Y_TOPLEFT <= SPI_D;
				8'h13:
					L1_X_BOTTOMRIGHT[7:0] <= SPI_D;
				8'h14:
					L1_X_BOTTOMRIGHT[8] <= SPI_D[0];
				8'h15:
					L1_Y_BOTTOMRIGHT <= SPI_D;
					
				8'h18:
					L2_X_TOPLEFT[7:0] <= SPI_D;
				8'h19:
					L2_X_TOPLEFT[8] <= SPI_D[0];
				8'h1A:
					L2_Y_TOPLEFT <= SPI_D;
				8'h1B:
					L2_X_BOTTOMRIGHT[7:0] <= SPI_D;
				8'h1C:
					L2_X_BOTTOMRIGHT[8] <= SPI_D[0];
				8'h1D:
					L2_Y_BOTTOMRIGHT <= SPI_D;
				
				8'h20:
					L3_X_TOPLEFT[7:0] <= SPI_D;
				8'h21:
					L3_X_TOPLEFT[8] <= SPI_D[0];
				8'h22:
					L3_Y_TOPLEFT <= SPI_D;
				8'h23:
					L3_X_BOTTOMRIGHT[7:0] <= SPI_D;
				8'h24:
					L3_X_BOTTOMRIGHT[8] <= SPI_D[0];
				8'h25:
					L3_Y_BOTTOMRIGHT <= SPI_D;

				endcase
			end
			else if(SPI_A >= 20'h81000 && SPI_A < 20'h82000)
			begin
				SPI_GOT_DATA <= 0;
				if(SPI_A[3:0] == 4'b0011) //Sprite shape....
				begin
					SpriteShape[SPI_A[9:4]] <= SPI_D;
				end
				else if (SPI_A[3:0] == 4'b0100) //Sprite layer
				begin
					SpriteLayer[SPI_A[9:4]] <= SPI_D[1:0];
				end
				else
				begin					
					SpriteConfigAdr <= SPI_A[3:0];
					SpriteConfigData <= SPI_D;
					SpriteConfigWR[SPI_A[9:4]] <= 1;
				end		
			end
			else if (SPI_A >= 20'h82000 && SPI_A < 20'h83000)
			begin
				SPI_GOT_DATA <= 0;
				ColorRAM_W <= 1;
			end
			else if(SPI_A < 20'h80000)
			begin
				State <= 8'h33;
			end
			else
			begin
				SPI_GOT_DATA <= 0;
			end
		end
		else
		//if(SpritePixelCounter >= 29695) State <= 8'h33;
		if(SpritePixelCounter >= (1024 * 27)) State <= 8'h33;
	end
	
	8'h33:
	//We are either done with the sprite data, or SPI might be interrupting us. We have two more
	//bytes to read in the pipe, though.
	begin
		probe <= 1;
		PixelWrite <= 0;
		PixelWrite[SpritePixelCounter_1[14:10]] <= 1;
		SpriteWriteAddress <= SpritePixelCounter_1[9:0];
		State <= 8'h34;
		if(SPI_GOT_DATA_B)
		begin
			RAM_A <= SPI_A[18:0];
			RAM_OE <= 1;
		end
	end
	
	8'h34:
	//Now read the last byte and then make the RAM data bus to outputs and write the data.
	begin
		probe <= 1;
		PixelWrite <= 0;
		PixelWrite[SpritePixelCounter[14:10]] <= 1;
		SpriteWriteAddress <= SpritePixelCounter[9:0];
		if(SPI_GOT_DATA_B)
		begin
			State <= 8'h35;
			RAM_D_dir <= 0;
			RAM_D_out <= SPI_D;
			RAM_WR <= 0;
		end
		else
		begin
			State <= 8'h00; //Done!
		end
	end
	8'h35:
	//Not much we can do during this cycle. =(
	begin
		probe <= 1;
		SPI_GOT_DATA <= 0;
		RAM_WR <= 1;
		State <= 8'h36;
	end
	
	8'h36:
	//Now write a new adress, enable RAM outputs and jump back!
	begin
		probe <= 1;
		RAM_OE <= 0;
		RAM_D_dir <= 1;
		RAM_A <= SpritePixelAddress;
		SpritePixelCounter <= SpritePixelCounter + 1;
		State <= 8'h31;
	end
	
	default:
	begin
		State <= 8'h00;
	end
	endcase

end

endmodule