library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU3 is
    port(
        clock       : in  std_logic;
        reset       : in  std_logic;

        -- Unused for this function, but kept for compatibility
        A           : in  unsigned(7 downto 0);
        B           : in  unsigned(7 downto 0);
        opcode      : in  unsigned(15 downto 0);   -- from decoder

        student_id  : in  unsigned(3 downto 0);    -- from FSM

        result_code : out std_logic_vector(3 downto 0); -- 1111 = 'y', 0000 = 'n'
        neg         : out std_logic                 -- unused
    );
end ALU3;

architecture Behavioral of ALU3 is
begin

    process(clock, reset)
    begin
        if reset = '0' then
            -- default = 'n'
            result_code <= "0000";
            neg         <= '0';

        elsif rising_edge(clock) then
            -----------------------------------------------------------
            -- Function A:
            -- If student_id is ODD → 'y'  (1111)
            -- If student_id is EVEN → 'n' (0000)
            -----------------------------------------------------------
            if student_id(0) = '1' then        -- LSB = 1 ⇒ odd
                result_code <= "1111";         -- show 'y'
            else
                result_code <= "0000";         -- show 'n'
            end if;

            neg <= '0';  -- not used in Problem 3
        end if;
    end process;

end Behavioral;
	
