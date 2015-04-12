transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik {Z:/home/jonas/FPGA/Grafik/SyncGenerator.v}
vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik {Z:/home/jonas/FPGA/Grafik/GrafikKlocka.v}
vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik {Z:/home/jonas/FPGA/Grafik/Testbild.v}
vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik {Z:/home/jonas/FPGA/Grafik/SPI_slave.v}
vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik {Z:/home/jonas/FPGA/Grafik/Sprite.v}
vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik {Z:/home/jonas/FPGA/Grafik/DP32Bytes.v}
vlog -vlog01compat -work work +incdir+Z:/home/jonas/FPGA/Grafik/db {Z:/home/jonas/FPGA/Grafik/db/grafikklocka_altpll.v}

