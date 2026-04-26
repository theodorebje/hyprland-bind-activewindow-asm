target := "hyprland-bind-activewindow"
src_dir := "src"
bin_dir := "bin"
port := "1234"

src := src_dir + "/" + target + ".asm"
obj := bin_dir + "/" + target + ".o"
bin := bin_dir + "/" + target

as := "aarch64-linux-gnu-as"
ld := "aarch64-linux-gnu-ld"
strip := "aarch64-linux-gnu-strip"
qemu := "qemu-aarch64"
gdb := "aarch64-linux-gnu-gdb"

# Default recipe
@default:
    just --list

# Create binary directory
mkdir:
    mkdir -p {{bin_dir}}

# Assemble .s into .o
build: mkdir
    {{as}} {{src}} -g -o {{obj}}

# Link .o into executable
link: build
    {{ld}} {{obj}} -o {{bin}}

strip:
    {{strip}} --strip-all {{bin}}

bloaty: link strip
    bloaty {{bin}}

# Build everything
all: link

# Run the program under QEMU
run *arguments: all
    {{qemu}} {{bin}} {{arguments}}

startqemu:

# Remove generated files
clean:
    rm -rf {{bin_dir}}

# Debug: start QEMU in gdb mode and attach gdb
debug corefile="": all
    -killall {{qemu}}
    bash -c '{{qemu}} -g {{port}} {{bin}} 0x7F & QEMU_PID=$! && trap "kill $QEMU_PID" EXIT && {{gdb}} -ex "target remote localhost:{{port}}" {{bin}} {{corefile}}'

strace input="": all
    {{qemu}} -strace {{bin}} {{input}}
