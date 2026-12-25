set(OPENDL_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../source")

set(OPENDL_PUBLIC_HEADERS
    "${OPENDL_SOURCE_DIR}/opendl.h"
    "${OPENDL_SOURCE_DIR}/dlcf.h"
    "${OPENDL_SOURCE_DIR}/prologue.h"
)

set(OPENDL_SOURCES
    ${OPENDL_PUBLIC_HEADERS}
    "${OPENDL_SOURCE_DIR}/common/ExoClass.h"
    "${OPENDL_SOURCE_DIR}/common/ExoClass.cpp"
    "${OPENDL_SOURCE_DIR}/osx-quartz/util.h"
    "${OPENDL_SOURCE_DIR}/osx-quartz/core_foundation.mm"
    "${OPENDL_SOURCE_DIR}/osx-quartz/opendl.mm"
)

add_library(OpenDL SHARED ${OPENDL_SOURCES})

# Enable Objective-C ARC across both command-line generators and Xcode
set_target_properties(OpenDL PROPERTIES
    XCODE_ATTRIBUTE_CLANG_ENABLE_OBJC_ARC YES
)
target_compile_options(OpenDL PRIVATE
    $<$<COMPILE_LANGUAGE:OBJC,OBJCXX>:-fobjc-arc>
)

set_target_properties(OpenDL PROPERTIES
    C_VISIBILITY_PRESET hidden
    CXX_VISIBILITY_PRESET hidden
    OBJC_VISIBILITY_PRESET hidden
    OBJCXX_VISIBILITY_PRESET hidden
    VISIBILITY_INLINED_HIDDEN YES
)

set_target_properties(OpenDL PROPERTIES
    FRAMEWORK TRUE
    FRAMEWORK_VERSION "A"
    MACOSX_FRAMEWORK_IDENTIFIER "org.whatever.OpenDL"
    MACOSX_RPATH TRUE
    PUBLIC_HEADER "${OPENDL_PUBLIC_HEADERS}"
)

target_include_directories(OpenDL
    PUBLIC
        $<BUILD_INTERFACE:${OPENDL_SOURCE_DIR}>
        $<INSTALL_INTERFACE:Headers>
)

find_library(CoreFoundation_framework CoreFoundation REQUIRED)
find_library(CoreGraphics_framework CoreGraphics REQUIRED)
find_library(CoreText_framework CoreText REQUIRED)

target_link_libraries(OpenDL
    PUBLIC
        ${CoreFoundation_framework}
        ${CoreGraphics_framework}
    PRIVATE
        ${CoreText_framework}
)
