cmake_minimum_required(VERSION 3.20)
project(cool C)
set(CMAKE_C_STANDARD 11)
# =========================================================
# Directories
# =========================================================
set(VENDOR_DIR ${CMAKE_SOURCE_DIR}/vendor)
set(GLFW_DIR ${VENDOR_DIR}/glfw)
set(CGLM_DIR ${VENDOR_DIR}/cglm)
set(LEIF_DIR ${VENDOR_DIR}/leif)
set(LIBCLIPBOARD_DIR ${VENDOR_DIR}/libclipboard)
# =========================================================
# GLFW
# =========================================================
set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
add_subdirectory(${GLFW_DIR} ${CMAKE_BINARY_DIR}/glfw)
# =========================================================
# cglm (header-only)
# =========================================================
add_library(cglm INTERFACE)
target_include_directories(cglm INTERFACE ${CGLM_DIR}/include)
# =========================================================
# libclipboard
# =========================================================
set(LIBCLIPBOARD_BUILD_SAMPLES OFF CACHE BOOL "" FORCE)
set(LIBCLIPBOARD_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(LIBCLIPBOARD_INSTALL OFF CACHE BOOL "" FORCE)
add_subdirectory(${LIBCLIPBOARD_DIR} ${CMAKE_BINARY_DIR}/libclipboard)
# =========================================================
# glad
# =========================================================
add_library(glad STATIC
    ${LEIF_DIR}/vendor/glad/src/glad.c
)
target_include_directories(glad PUBLIC
    ${LEIF_DIR}/vendor/glad/include
)
# =========================================================
# leif
# =========================================================
add_library(leif STATIC
    ${LEIF_DIR}/leif.c
)
target_include_directories(leif PUBLIC
    ${LEIF_DIR}/include
    ${LEIF_DIR}
    ${LEIF_DIR}/vendor/glad/include
    ${LEIF_DIR}/vendor/stb_image
    ${LEIF_DIR}/vendor/stb_image_resize
    ${LEIF_DIR}/vendor/stb_truetype
    ${CGLM_DIR}/include
    ${LIBCLIPBOARD_DIR}/include
    ${LIBCLIPBOARD_DIR}/build/include
)
target_compile_definitions(leif PUBLIC LF_GLFW)
target_link_libraries(leif PUBLIC glad glfw cglm clipboard)
# =========================================================
# Main executable
# =========================================================
add_executable(${PROJECT_NAME} src/main.c)
target_compile_definitions(${PROJECT_NAME} PRIVATE LF_GLFW)
target_include_directories(${PROJECT_NAME} PRIVATE
    ${CGLM_DIR}/include
    ${LIBCLIPBOARD_DIR}/include
    ${LIBCLIPBOARD_DIR}/build/include
)
target_link_libraries(${PROJECT_NAME} PRIVATE
    leif
    glfw
    clipboard
    opengl32
    gdi32
    m
)
# =========================================================
# Release mode
# =========================================================
option(RELEASE "Build release binary (stripped, optimized, no console)" OFF)
if(RELEASE)
    target_compile_options(${PROJECT_NAME} PRIVATE -O3 -ffast-math)
    target_link_options(${PROJECT_NAME} PRIVATE -mwindows -s)
else()
    target_compile_options(${PROJECT_NAME} PRIVATE -O3 -Wall -ffast-math)
endif()
