library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity BRAM_Writer is
    Port (
        clk          : in  STD_LOGIC;
        rst          : in  STD_LOGIC;
        data_in      : in  STD_LOGIC_VECTOR(7 downto 0);
        data_ready   : in  STD_LOGIC;
        reg_index    : in  STD_LOGIC_VECTOR(3 downto 0);
        btn_pen_down : in  STD_LOGIC;
        en_sw        : in  STD_LOGIC;
        bram_addr    : out STD_LOGIC_VECTOR(10 downto 0);
        bram_din     : out STD_LOGIC_VECTOR(31 downto 0);
        bram_we      : out STD_LOGIC_VECTOR(3 downto 0);
        bram_en      : out STD_LOGIC
    );
end BRAM_Writer;

architecture BRAM_Writer_Behavioral of BRAM_Writer is
    signal data_ready_prev : STD_LOGIC := '0';
begin
    bram_en <= '1';

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                bram_we         <= "0000";
                bram_addr       <= (others => '0');
                bram_din        <= (others => '0');
                data_ready_prev <= '0';
            else
                data_ready_prev <= data_ready;
                if (data_ready = '1' and data_ready_prev = '0') then
                    bram_we   <= "1111";
                    bram_addr <= "00000" & reg_index & "00";
                    bram_din  <= x"000" & "00" & en_sw & btn_pen_down & x"00" & data_in;
                else
                    bram_we   <= "0000";
                end if;
            end if;
        end if;
    end process;
end BRAM_Writer_Behavioral;