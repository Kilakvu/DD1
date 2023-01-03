onerror {resume}
quietly virtual signal -install /test_cronometro/dut { (context /test_cronometro/dut )(seg_d_st1 &seg_u_st1 &dec_st1 )} ST1
quietly virtual signal -install /test_cronometro/dut { (context /test_cronometro/dut )(seg_d_st2 &seg_u_st2 &dec_st2 )} ST2
quietly WaveActivateNextPane {} 0
add wave -noupdate /test_cronometro/dut/clk
add wave -noupdate /test_cronometro/dut/rst_n
add wave -noupdate /test_cronometro/dut/sto_1
add wave -noupdate /test_cronometro/dut/sto_2
add wave -noupdate /test_cronometro/dut/ini_c
add wave -noupdate -radix unsigned /test_cronometro/dut/seg_d
add wave -noupdate -radix unsigned -childformat {{/test_cronometro/dut/seg_u(3) -radix unsigned} {/test_cronometro/dut/seg_u(2) -radix unsigned} {/test_cronometro/dut/seg_u(1) -radix unsigned} {/test_cronometro/dut/seg_u(0) -radix unsigned}} -subitemconfig {/test_cronometro/dut/seg_u(3) {-height 15 -radix unsigned} /test_cronometro/dut/seg_u(2) {-height 15 -radix unsigned} /test_cronometro/dut/seg_u(1) {-height 15 -radix unsigned} /test_cronometro/dut/seg_u(0) {-height 15 -radix unsigned}} /test_cronometro/dut/seg_u
add wave -noupdate -radix unsigned /test_cronometro/dut/dec
add wave -noupdate -radix hexadecimal /test_cronometro/dut/ST1
add wave -noupdate -radix hexadecimal /test_cronometro/dut/ST2
add wave -noupdate -radix unsigned /test_cronometro/dut/seg_d_st1
add wave -noupdate -radix unsigned /test_cronometro/dut/seg_u_st1
add wave -noupdate -radix unsigned /test_cronometro/dut/dec_st1
add wave -noupdate -radix unsigned /test_cronometro/dut/seg_d_st2
add wave -noupdate -radix unsigned /test_cronometro/dut/seg_u_st2
add wave -noupdate -radix unsigned /test_cronometro/dut/dec_st2
add wave -noupdate -radix unsigned -childformat {{/test_cronometro/dut/cnt(22) -radix unsigned} {/test_cronometro/dut/cnt(21) -radix unsigned} {/test_cronometro/dut/cnt(20) -radix unsigned} {/test_cronometro/dut/cnt(19) -radix unsigned} {/test_cronometro/dut/cnt(18) -radix unsigned} {/test_cronometro/dut/cnt(17) -radix unsigned} {/test_cronometro/dut/cnt(16) -radix unsigned} {/test_cronometro/dut/cnt(15) -radix unsigned} {/test_cronometro/dut/cnt(14) -radix unsigned} {/test_cronometro/dut/cnt(13) -radix unsigned} {/test_cronometro/dut/cnt(12) -radix unsigned} {/test_cronometro/dut/cnt(11) -radix unsigned} {/test_cronometro/dut/cnt(10) -radix unsigned} {/test_cronometro/dut/cnt(9) -radix unsigned} {/test_cronometro/dut/cnt(8) -radix unsigned} {/test_cronometro/dut/cnt(7) -radix unsigned} {/test_cronometro/dut/cnt(6) -radix unsigned} {/test_cronometro/dut/cnt(5) -radix unsigned} {/test_cronometro/dut/cnt(4) -radix unsigned} {/test_cronometro/dut/cnt(3) -radix unsigned} {/test_cronometro/dut/cnt(2) -radix unsigned} {/test_cronometro/dut/cnt(1) -radix unsigned} {/test_cronometro/dut/cnt(0) -radix unsigned}} -subitemconfig {/test_cronometro/dut/cnt(22) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(21) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(20) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(19) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(18) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(17) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(16) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(15) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(14) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(13) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(12) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(11) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(10) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(9) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(8) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(7) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(6) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(5) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(4) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(3) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(2) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(1) {-height 15 -radix unsigned} /test_cronometro/dut/cnt(0) {-height 15 -radix unsigned}} /test_cronometro/dut/cnt
add wave -noupdate /test_cronometro/dut/tic
add wave -noupdate /test_cronometro/dut/ena
add wave -noupdate /test_cronometro/dut/reset
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {6245134 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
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
WaveRestoreZoom {0 ps} {126745500 ps}
