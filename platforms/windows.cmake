set(OPENDL_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/source")

set(OPENDL_PUBLIC_HEADERS
    "${OPENDL_SOURCE_DIR}/opendl.h"
    "${OPENDL_SOURCE_DIR}/dlcf.h"
    "${OPENDL_SOURCE_DIR}/prologue.h"
)

set(OPENDL_SOURCES
    ${OPENDL_PUBLIC_HEADERS}
    "${OPENDL_SOURCE_DIR}/common/dlcf.cpp"
    "${OPENDL_SOURCE_DIR}/common/ExoClass.h"
    "${OPENDL_SOURCE_DIR}/common/ExoClass.cpp"
    "${OPENDL_SOURCE_DIR}/common/geometry.h"
    "${OPENDL_SOURCE_DIR}/common/geometry.cpp"
    "${OPENDL_SOURCE_DIR}/common/pathstuff.h"
    "${OPENDL_SOURCE_DIR}/common/util.h"
    "${OPENDL_SOURCE_DIR}/common/util.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/caching.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/caching.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/COMStuff.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/dllmain.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/header.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/OpenDL.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/private_defs.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/targetver.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/unicodestuff.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/unicodestuff.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGBitmapContext.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGBitmapContext.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGColor.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGColor.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGColorSpace.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGColorSpace.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGContext.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGContext.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGGradient.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGGradient.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGImage.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGImage.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGPath.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CG/CGPath.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFont.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFont.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFontDescriptor.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFontDescriptor.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFrame.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFrame.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFrameSetter.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTFrameSetter.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTLine.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTLine.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTParagraphStyle.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTParagraphStyle.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTRun.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/classes/CT/CTRun.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/CoreTextFormatSpec.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/CoreTextFormatSpec.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/CoreTextRenderer.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/CoreTextRenderer.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/DWriteFontUtils.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/DWriteFontUtils.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/DWriteLayout.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/DWriteLayout.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/MyTextAnalyzer.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/MyTextAnalyzer.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/MyTextRenderer.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/MyTextRenderer.cpp"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/MyUnknown.h"
    "${OPENDL_SOURCE_DIR}/win-direct2d/directwrite/MyUnknown.cpp"
)

if(NOT TARGET cfminimal)
    add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/deps/CFMinimal" "${CMAKE_CURRENT_BINARY_DIR}/cfminimal")
endif()

add_library(OpenDL SHARED ${OPENDL_SOURCES})

target_compile_definitions(OpenDL PRIVATE
    OPENDL_EXPORTS
    UNICODE
    _UNICODE
)

target_compile_options(OpenDL PRIVATE
    /W3
    /permissive-
)

target_include_directories(OpenDL
    PUBLIC
        $<BUILD_INTERFACE:${OPENDL_SOURCE_DIR}>
        $<INSTALL_INTERFACE:include>
)

target_link_libraries(OpenDL
    PRIVATE
        cfminimal
        d2d1
        windowscodecs
        dwrite
)

source_group(TREE "${OPENDL_SOURCE_DIR}" FILES ${OPENDL_SOURCES})
