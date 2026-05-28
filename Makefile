CC = gcc
CFLAGS = -O3 -Wall -Iglfw/include -Ileif/include -Icglm/include

# leif
leif_cflags = -Iglfw/include/ -Ileif/vendor/glad/include -Ileif/vendor/stb_image/ \
              -Ileif/vendor/stb_truetype -Ileif/vendor/stb_image_resize \
              -Icglm/include/ -Ilibclipboard/include -Ilibclipboard/build/include
leif_cflags += -DLF_GLFW -O3 -ffast-math 
leif_bin = leif/lib/leif.a
leif_obj = leif/lib/leif.o
leif_bin_dir = leif\lib

glfw_bin = glfw/build/src/libglfw3.a
libclipboard_bin = libclipboard/build/lib/libclipboard.a

cool: src/main.c $(leif_bin) $(glfw_bin) $(libclipboard_bin)
	$(CC) $(CFLAGS) src/main.c -o cool $(leif_bin) $(glfw_bin) $(libclipboard_bin) $(lib) -lgdi32 -lopengl32

$(glfw_bin):
	cd glfw; cmake -Bbuild
	ninja -C glfw/build/

$(libclipboard_bin):
	cd libclipboard; cmake -Bbuild
	ninja -C libclipboard/build/
	
$(leif_bin): $(leif_obj)
	ar cr $(leif_bin) leif/lib/*.o

$(leif_dyl): $(leif_bin_dir)
	$(CC) $(leif_cflags) -c leif/leif.c -o $(leif_dyl)
	$(CC) -c leif/vendor/glad/src/glad.c -o leif/lib/glad.o

$(leif_bin_dir):
	mkdir $(leif_bin_dir)

