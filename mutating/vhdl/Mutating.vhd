library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.math_real.all;

entity Mutating is
    port(
        clk: in std_logic;
        x: in std_logic_vector(3 downto 0);
        z: out std_logic
    );
end Mutating;

architecture Behavioral of Mutating is
    signal y: std_logic;
    component LLFSMC is
        port(
            clk: in std_logic;
            EXTERNAL_x: in std_logic_vector(3 downto 0);
            EXTERNAL_y: out std_logic
        );
    end component;
    component LLFSMD is
        port(
            clk: in std_logic;
            EXTERNAL_y: in std_logic;
            EXTERNAL_z: out std_logic
        );
    end component;
begin
    LLFSMC_Instance: component LLFSMC port map (
        clk => clk,
        EXTERNAL_x => x,
        EXTERNAL_y => y
    );
    LLFSMD_Instance: component LLFSMD port map (
        clk => clk,
        EXTERNAL_y => y,
        EXTERNAL_z => z
    );
end Behavioral;
