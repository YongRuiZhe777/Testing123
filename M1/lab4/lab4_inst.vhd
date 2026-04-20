	component lab4 is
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
			key1_export : in    std_logic                     := 'X';             -- export
			led_export  : out   std_logic_vector(7 downto 0);                     -- export
			led8_export : out   std_logic;                                        -- export
			msb_export  : in    std_logic                     := 'X'              -- export
		);
	end component lab4;

	u0 : component lab4
		port map (
			clk_clk     => CONNECTED_TO_clk_clk,     --  clk.clk
			dram_addr   => CONNECTED_TO_dram_addr,   -- dram.addr
			dram_ba     => CONNECTED_TO_dram_ba,     --     .ba
			dram_cas_n  => CONNECTED_TO_dram_cas_n,  --     .cas_n
			dram_cke    => CONNECTED_TO_dram_cke,    --     .cke
			dram_cs_n   => CONNECTED_TO_dram_cs_n,   --     .cs_n
			dram_dq     => CONNECTED_TO_dram_dq,     --     .dq
			dram_dqm    => CONNECTED_TO_dram_dqm,    --     .dqm
			dram_ras_n  => CONNECTED_TO_dram_ras_n,  --     .ras_n
			dram_we_n   => CONNECTED_TO_dram_we_n,   --     .we_n
			gpio_export => CONNECTED_TO_gpio_export, -- gpio.export
			key1_export => CONNECTED_TO_key1_export, -- key1.export
			led_export  => CONNECTED_TO_led_export,  --  led.export
			led8_export => CONNECTED_TO_led8_export, -- led8.export
			msb_export  => CONNECTED_TO_msb_export   --  msb.export
		);

