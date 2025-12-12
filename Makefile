ASM = nasm  # Define the asembler

SRC_DIR = src
BUILD_DIR = build

$(BUILD_DIR)/main_floppy.img: $(BUILD_DIR)/main.bin
	cp $(BUILD_DIR)/main.bin $(BUILD_DIR)/main_floppy.img   # Target: Dependency then Code to execute
	# Copy all the things from main.bin to main_floppy.img 
	# Floppy.img is a disguise to trick your computer into booting your code
	# By standard we are making sure that the size of the floppy disk is exactly 1.44MB
	truncate -s 1440k $(BUILD_DIR)/main_floppy.img

$(BUILD_DIR)/main.bin: $(SRC_DIR)/main.asm
	$(ASM) $(SRC_DIR)/main.asm -f bin -o $(BUILD_DIR)/main.bin  
