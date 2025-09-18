LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ALU3 is -- ALU unit includes Reg. 3
    port (
        clk, res : in std_logic;
        Reg1, Reg2 : in std_logic_vector(7 downto 0); -- 8-bit inputs A & B from Reg. 1 & Reg. 2
        opcode : in std_logic_vector(15 downto 0); -- 8-bit opcode from Decoder
        studentidin : in std_logic_vector(3 downto 0); -- 4-bit student ID
        R1 : out std_logic_vector(3 downto 0) -- 4-bit output for 'y' or 'n'
    );
end ALU3;

architecture calculation of ALU3 is
    signal Reg1_upper, Reg1_lower : std_logic_vector(3 downto 0); -- 4-bit nibbles
begin
    -- Extract upper and lower nibbles of Reg1
    Reg1_upper <= Reg1(7 downto 4);
    Reg1_lower <= Reg1(3 downto 0);

    process (clk, res)
    begin
        if res = '1' then
            R1 <= "----";  -- Reset value for R1
        elsif (clk'EVENT AND clk = '1') then
            if opcode /= "0000000000000000" then
                case opcode is
                    when "0000000000000001" => 
                        -- Check if any nibble of Reg1 is less than student_id
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000000000010" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000000000100" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000000001000" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000000010000" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000000100000" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000001000000" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000010000000" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when "0000000100000000" => 
                        -- Same check for the next opcode
                        if (Reg1_upper < studentidin) or (Reg1_lower < studentidin) then
                            R1 <= "0000";  -- Output 'y'
                        else
                            R1 <= "1111";  -- Output 'n'
                        end if;
                    when others =>
                        R1 <= "----"; -- Don't care, do nothing
                end case;
            end if;
        end if;
    end process;
end calculation;