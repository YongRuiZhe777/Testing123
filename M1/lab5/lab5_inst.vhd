	component lab5 is
		port (
			clk_clk     : in    std_logic                     := 'X';             -- clk
			dram_addr   : out   std_logic_vector(12 downto 0);                    -- addr
			dram_ba     : out   std_logic_vector(1 downto 0);                     -- ba
			dram_cas_n  : out   std_logic;                                        -- cas_n
			dram_cke    : out   std_logic;                                        -- cke
			dram_cs_n   : out   std_logic;                                        -- cs_n
			dram_dq     : inout std_logic_vector(15 downto 0) := (others => 'X'); -- dq
			dram_dqm    : out   std_logic_vector(1 downto 0);                     -- dqm
			dram_ras_n  : out   std_logic;                                        -- ras_n
			dram_we_n   : out   std_logic;                                        -- we_n
			gpio_export : out   std_logic;                                        -- export
			hex0_export : out   std_logic_vector(6 downto 0);                     -- export
			key1_export : in    std_logic                     := 'X';             -- export
			led_export  : out   std_logic_vector(7 downto 0);                     -- export
			led8_export : out   std_logic;                                        -- export
			msb_export  : in    std_logic                     := 'X';             -- export
			uart_rxd    : in    std_logic                     := 'X';             -- rxd
			uart_txd    : out   std_logic;                                        -- txd
			vga_CLK     : out   std_logic;                                        -- CLK
			vga_HS      : out   std_logic;                                        -- HS
			vga_VS      : out   std_logic;                                        -- VS
			vga_BLANK   : out   std_logic;                                        -- BLANK
			vga_SYNC    : out   std_logic;                                        -- SYNC
			vga_R       : out   std_logic_vector(7 downto 0);                     -- R
			vga_G       : out   std_logic_vector(7 downto 0);                     -- G
			vga_B       : out   std_logic_vector(7 downto 0);                     -- B
			clk_0_clk   : in    std_logic                     := 'X'              -- clk
		);
	end component lab5;

	u0 : component lab5
		port map (
			clk_clk     => CONNECTED_TO_clk_clk,     --   clk.clk
			dram_addr   => CONNECTED_TO_dram_addr,   --  dram.addr
			dram_ba     => CONNECTED_TO_dram_ba,     --      .ba
			dram_cas_n  => CONNECTED_TO_dram_cas_n,  --      .cas_n
			dram_cke    => CONNECTED_TO_dram_cke,    --      .cke
			dram_cs_n   => CONNECTED_TO_dram_cs_n,   --      .cs_n
			dram_dq     => CONNECTED_TO_dram_dq,     --      .dq
			dram_dqm    => CONNECTED_TO_dram_dqm,    --      .dqm
			dram_ras_n  => CONNECTED_TO_dram_ras_n,  --      .ras_n
			dram_we_n   => CONNECTED_TO_dram_we_n,   --      .we_n
			gpio_export => CONNECTED_TO_gpio_export, --  gpio.export
			hex0_export => CONNECTED_TO_hex0_export, --  hex0.export
			key1_export => CONNECTED_TO_key1_export, --  key1.export
			led_export  => CONNECTED_TO_led_export,  --   led.export
			led8_export => CONNECTED_TO_led8_export, --  led8.export
			msb_export  => CONNECTED_TO_msb_export,  --   msb.export
			uart_rxd    => CONNECTED_TO_uart_rxd,    --  uart.rxd
			uart_txd    => CONNECTED_TO_uart_txd,    --      .txd
			vga_CLK     => CONNECTED_TO_vga_CLK,     --   vga.CLK
			vga_HS      => CONNECTED_TO_vga_HS,      --      .HS
			vga_VS      => CONNECTED_TO_vga_VS,      --      .VS
			vga_BLANK   => CONNECTED_TO_vga_BLANK,   --      .BLANK
			vga_SYNC    => CONNECTED_TO_vga_SYNC,    --      .SYNC
			vga_R       => CONNECTED_TO_vga_R,       --      .R
			vga_G       => CONNECTED_TO_vga_G,       --      .G
			vga_B       => CONNECTED_TO_vga_B,       --      .B
			clk_0_clk   => CONNECTED_TO_clk_0_clk    -- clk_0.clk
		);

