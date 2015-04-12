library verilog;
use verilog.vl_types.all;
entity SPI_slave is
    port(
        nCS             : in     vl_logic;
        spi_clk         : in     vl_logic;
        MOSI            : in     vl_logic;
        MISO            : out    vl_logic;
        Data_to_send    : in     vl_logic_vector(7 downto 0);
        SPI_A           : out    vl_logic_vector(19 downto 0);
        SPI_D           : out    vl_logic_vector(7 downto 0);
        SPI_HAS_DATA    : out    vl_logic;
        clk             : in     vl_logic;
        probe           : out    vl_logic
    );
end SPI_slave;
