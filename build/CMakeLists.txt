cmake_minimum_required(VERSION 3.22)

if(APPLE)
    set(CMAKE_OSX_DEPLOYMENT_TARGET "14.6" CACHE STRING "Minimum macOS version")
endif()

project(OpenDL)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if(WIN32)
    if(MSVC)
        message(STATUS "Configuring OpenDL for Windows (MSVC)")
        # TODO: migrate from build/msvc to platforms/windows.cmake
        message(FATAL_ERROR "Windows CMake build is not yet migrated (see build/msvc)")
    else()
        message(FATAL_ERROR "Unsupported Windows compiler")
    endif()
elseif(APPLE)
    message(STATUS "Configuring OpenDL for macOS")
    enable_language(OBJC OBJCXX)
    set(CMAKE_OBJCXX_STANDARD 23)
    set(CMAKE_OBJCXX_STANDARD_REQUIRED ON)
    include(platforms/macos.cmake)
elseif(UNIX)
    message(STATUS "Configuring OpenDL for Linux")
    # TODO: migrate from build/clion to platforms/linux.cmake
    message(FATAL_ERROR "Linux CMake build is not yet migrated (see build/clion)")
else()
    message(FATAL_ERROR "Unsupported platform")
endif()
