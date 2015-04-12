library verilog;
use verilog.vl_types.all;
entity TestScreen is
    port(
        clk             : in     vl_logic;
        VideoActive     : in     vl_logic;
        line            : in     vl_logic_vector(8 downto 0);
        pixel           : in     vl_logic_vector(9 downto 0);
        R               : out    vl_logic_vector(7 downto 0);
        G               : out    vl_logic_vector(7 downto 0);
        B               : out    vl_logic_vector(7 downto 0);
        NumberOfpixels  : out    vl_logic_vector(9 downto 0);
        pixelclk        : in     vl_logic;
        SPI_A           : in     vl_logic_vector(19 downto 0);
        SPI_D           : in     vl_logic_vector(7 downto 0);
        SPI_W           : in     vl_logic;
        RAM_D           : inout  vl_logic_vector(7 downto 0);
        RAM_A           : out    vl_logic_vector(18 downto 0);
        RAM_CS          : out    vl_logic;
        RAM_OE          : out    vl_logic;
        RAM_WR          : out    vl_logic;
        TestActive      : in     vl_logic;
        probe           : out    vl_logic
    );
end TestScreen;
