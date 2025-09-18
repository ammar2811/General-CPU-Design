LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ALU2 is
    port (
        clk, res : in std_logic;
        Reg1, Reg2 : in std_logic_vector(7 downto 0); -- 8-bit inputs A & B from Reg. 1 & Reg. 2
        opcode : in std_logic_vector(15 downto 0); -- 8-bit opcode from Decoder
        R1 : out std_logic_vector(3 downto 0);
        R2 : out std_logic_vector(3 downto 0);
        Sign2 : OUT STD_LOGIC;
        Sign1 : OUT STD_LOGIC
    );
end ALU2;

architecture calculation of ALU2 is
    SIGNAL Result : STD_LOGIC_VECTOR(7 downto 0);
begin
    process (clk, res)
    begin
        if res = '1' then
            Result <= "00000000";
        elsif (clk'EVENT AND clk = '1') then
            case opcode is
                when "0000000000000001" =>  -- Decrement B by 9
                    Result <= std_logic_vector(unsigned(Reg2) - 9);

                when "0000000000000010" =>  -- Swap the lower and upper 4 bits of B
                    Result(7 downto 4) <= Reg2(3 downto 0);
                    Result(3 downto 0) <= Reg2(7 downto 4);

                when "0000000000000100" =>  -- Shift A to left by 2 bits, input bit = 0 (SHL)
                    Result <= "00" & Reg1(7 downto 2);

                when "0000000000001000" =>  -- Produce the result of NANDing A and B
                    Result <= std_logic_vector(not (unsigned(Reg1) and unsigned(Reg2)));

                when "0000000000010000" =>  -- Find the greater value of A and B (Max(A,B))
                    if unsigned(Reg1) > unsigned(Reg2) then
                        Result <= Reg1;
                    else
                        Result <= Reg2;
                    end if;

                when "0000000000100000" =>  -- Invert the even bits of B
                    Result(7) <= Reg2(7);
                    Result(6) <= not Reg2(6);
                    Result(5) <= Reg2(5);
                    Result(4) <= not Reg2(4);
                    Result(3) <= Reg2(3);
                    Result(2) <= not Reg2(2);
                    Result(1) <= Reg2(1);
                    Result(0) <= not Reg2(0);

                when "0000000001000000" =>  -- Produce null on the output
                    Result <= "XXXXXXXX";  -- Undefined state

                when "0000000010000000" =>  -- Replace the upper four bits of B by the upper four bits of A
                    Result(7 downto 4) <= Reg1(7 downto 4);
                    Result(3 downto 0) <= Reg2(3 downto 0);

                when others =>
                    Result <= "--------";  -- Don't care, do nothing
            end case;
        end if;

        R1 <= Result(3 downto 0);
        R2 <= Result(7 downto 4);
        Sign2 <= Result(7);
        Sign1 <= Result(3);
    end process;
end calculation;