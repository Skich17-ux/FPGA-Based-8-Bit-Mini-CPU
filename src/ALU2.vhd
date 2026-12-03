library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU2 is
    port(
 student_id : in unsigned(3 downto 0);
        Clock : in  std_logic;
        A, B  : in  unsigned(7 downto 0);
        OP    : in  unsigned(15 downto 0);
        Neg   : out std_logic;
        R1    : out unsigned(3 downto 0);
        R2    : out unsigned(3 downto 0)
    );
end ALU2;

architecture behavior of ALU2 is
    signal RegA, RegB : unsigned(7 downto 0);
    signal Result     : unsigned(7 downto 0) := (others => '0');
begin

    RegA <= A;
    RegB <= B;

    process(Clock)
    begin
        if rising_edge(Clock) then

            case OP is

               
                when "0000000000000001" =>
                    Result <= RegA + 2;
                    Neg <= '0';

               
                when "0000000000000010" =>
                    Result <= "00" & RegB(7 downto 2);
                    Neg <= '0';

       
                when "0000000000000100" =>
                    Result <= "1111" & RegA(7 downto 4);
                    Neg <= '0';

               
                when "0000000000001000" =>
                    if RegA < RegB then
                        Result <= RegA;
                    else
                        Result <= RegB;
                    end if;
                    Neg <= '0';


                when "0000000000010000" =>
                    Result <= RegA(1 downto 0) & RegA(7 downto 2);
                    Neg <= '0';

               
                when "0000000000100000" =>
                    Result <= RegB(0) & RegB(1) & RegB(2) & RegB(3)
                           & RegB(4) & RegB(5) & RegB(6) & RegB(7);
                    Neg <= '0';

               
                when "0000000001000000" =>
                    Result <= RegA xor RegB;
                    Neg <= '0';

               
                when "0000000010000000" =>
                    Result <= (RegA + RegB) - 4;
                    Neg <= '0';

               
                when "0000000100000000" =>
                    Result <= (others => '1');
                    Neg <= '0';

             
                when others =>
                    Result <= (others => '0');
                    Neg <= '0';

            end case;

        end if;
    end process;

    -- Split output to 7-segment displays
    R1 <= Result(3 downto 0);
    R2 <= Result(7 downto 4);

end behavior;