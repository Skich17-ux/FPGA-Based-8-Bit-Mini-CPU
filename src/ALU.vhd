LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;
USE ieee.numeric_std.ALL;

ENTITY ALU IS
PORT(Clock : IN std_logic;
		A	: IN std_logic_vector(7 DOWNTO 0);
		B 	: IN std_logic_vector(7 DOWNTO 0);
		student_id : IN unsigned(3 DOWNTO 0);
		OP	 	: IN unsigned(15 DOWNTO 0);
		neg 	: OUT std_logic;
		r1 	: OUT std_logic_vector(3 DOWNTO 0);
		r2 	: OUT std_logic_vector(3 DOWNTO 0));
END ALU;

ARCHITECTURE calc OF ALU IS
SIGNAL reg1, reg2, result : std_logic_vector(7 DOWNTO 0) := (OTHERS => '0');
SIGNAL reg4 : unsigned (0 TO 7);
BEGIN

reg1 <= A;
reg2 <= B;
PROCESS (Clock, OP)
BEGIN
	IF (rising_edge(Clock)) THEN
		CASE OP IS
			WHEN "0000000000000001" => 
			result <= reg1+ reg2;
			neg<='0';
			
			
			WHEN "0000000000000010" => 
				IF reg1>reg2 THEN
				result <= reg1 - reg2;
				neg<='0';
				ELSE
				
				result <= reg2 - reg1;
				neg<='1';
				END IF;
				
				
			WHEN "0000000000000100" => 
			result <= NOT(reg1);
			neg<='0';
			
			
			WHEN "0000000000001000" => 
			result <= NOT(reg1 AND reg2);
			neg<='0';
			
			
			WHEN "0000000000010000" =>
			result <= NOT(reg1 OR reg2);
			neg<='0';
			
			
			WHEN "0000000000100000" =>
			result <=(reg1 AND reg2);
			neg<='0';
			
			
			WHEN "0000000001000000" => 
			result <= (reg1 XOR reg2);
			neg<='0';
			
			
			WHEN "0000000010000000" =>
			result <= (reg1 OR reg2);
			neg<='0';
			
			
			WHEN "0000000100000000" =>
			result <= (reg1 XNOR reg2);
			neg<='0';
			
			
			WHEN OTHERS => result <= "00000000";
		END CASE;

		END IF;

		END PROCESS;
		
r1 <= result(3 DOWNTO 0);
r2 <= result(7 DOWNTO 4);

END calc;