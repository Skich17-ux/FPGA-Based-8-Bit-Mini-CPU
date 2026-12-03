LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;
USE ieee.numeric_std.ALL;

ENTITY Latch1 IS
	PORT ( A : IN std_logic_vector (7 DOWNTO 0);
				resetn : IN std_logic;
				 clock  :IN std_logic; 
				Q : OUT std_logic_vector(7 DOWNTO 0));
END Latch1;

ARCHITECTURE Latch1 OF Latch1 IS
BEGIN
	PROCESS(resetn, clock)
	BEGIN 
	IF resetn = '0' THEN	
				Q <= "00000000";
				
			ELSIF clock'EVENT and clock ='1' THEN
				Q <= A;
		END IF;
	END PROCESS;
END Latch1;