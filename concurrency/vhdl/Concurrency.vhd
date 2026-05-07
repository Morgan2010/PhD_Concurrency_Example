library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.math_real.all;

entity Concurrency is
    port(
        clk: in std_logic;
        x: in std_logic_vector(3 downto 0);
        y: out std_logic;
        z: out std_logic
    );
end Concurrency;

architecture Behavioral of Concurrency is
    component LLFSMA is
        port(
            clk: in std_logic;
            EXTERNAL_x: in std_logic_vector(3 downto 0);
            EXTERNAL_y: out std_logic
        );
    end component;
    component LLFSMB is
        port(
            clk: in std_logic;
            EXTERNAL_x: in std_logic_vector(3 downto 0);
            EXTERNAL_z: out std_logic
        );
    end component;
begin
    LLFSMA_Instance: component LLFSMA port map (
        clk => clk,
        EXTERNAL_x => x,
        EXTERNAL_y => y
    );
    LLFSMB_Instance: component LLFSMB port map (
        clk => clk,
        EXTERNAL_x => x,
        EXTERNAL_z => z
    );
end Behavioral;
