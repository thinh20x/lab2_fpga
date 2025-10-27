onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_FIR/dut/en_i
add wave -noupdate /tb_FIR/dut/rst_ni
add wave -noupdate -format Analog-Step -height 74 -max 8293820.0 -min -8199190.0 /tb_FIR/dut/IN
add wave -noupdate -format Analog-Step -height 74 -max 1420450.0 -min -1420450.0 -radix decimal /tb_FIR/dut/OUT
add wave -noupdate -format Analog-Step -height 74 -max 23831125538294.996 -min -23696937805883.0 -radix decimal /tb_FIR/dut/sum_debug
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {5735 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 109
configure wave -valuecolwidth 183
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {3372 ns} {12470 ns}
