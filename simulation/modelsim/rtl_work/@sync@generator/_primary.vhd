library verilog;
use verilog.vl_types.all;
entity SyncGenerator is
    port(
        clk             : in     vl_logic;
        sync            : out    vl_logic;
        NrOfPixels      : in     vl_logic_vector(9 downto 0);
        pixel           : out    vl_logic_vector(9 downto 0);
        line            : out    vl_logic_vector(8 downto 0);
        videoActive     : out    vl_logic;
        pixelclk        : out    vl_logic;
        frameclock      : out    vl_logic
    );
end SyncGenerator;
