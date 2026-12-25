cmake_minimum_required(VERSION 3.22)

if(APPLE)
    set(CMAKE_OSX_DEPLOYMENT_TARGET "14.6" CACHE STRING "Minimum macOS version")
endif()

project(apidemo)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if(APPLE)
    enable_language(OBJC OBJCXX)
    set(CMAKE_OBJCXX_STANDARD 23)
    set(CMAKE_OBJCXX_STANDARD_REQUIRED ON)
endif()

add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../../../build" "${CMAKE_CURRENT_BINARY_DIR}/opendl_build")
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../deps/openwl/library" "${CMAKE_CURRENT_BINARY_DIR}/openwl_build")

if(WIN32)
    if(MSVC)
        message(STATUS "Configuring apidemo for Windows (MSVC)")
        # TODO: migrate from examples/apidemo/build/msvc to platforms/windows.cmake
        message(FATAL_ERROR "Windows CMake build is not yet migrated (see examples/apidemo/build/msvc)")
    else()
        message(FATAL_ERROR "Unsupported Windows compiler")
    endif()
elseif(APPLE)
    message(STATUS "Configuring apidemo for macOS")
    include(platforms/macos.cmake)
elseif(UNIX)
    message(STATUS "Configuring apidemo for Linux")
    # TODO: migrate from examples/apidemo/build/clion to platforms/linux.cmake
    message(FATAL_ERROR "Linux CMake build is not yet migrated (see examples/apidemo/build/clion)")
else()
    message(FATAL_ERROR "Unsupported platform")
endif()

if(APPLE)
    set(APIDEMO_CONTENT_DEST "$<TARGET_BUNDLE_DIR:apidemo>/../_democontent")
else()
    set(APIDEMO_CONTENT_DEST "$<TARGET_FILE_DIR:apidemo>/_democontent")
endif()

add_custom_command(TARGET apidemo POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/../_democontent"
        "${APIDEMO_CONTENT_DEST}"
    COMMENT "Copying _democontent folder to output directory"
)
