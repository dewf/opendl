set(OPENDL_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../source")

set(OPENDL_PUBLIC_HEADERS
    "${OPENDL_SOURCE_DIR}/opendl.h"
    "${OPENDL_SOURCE_DIR}/dlcf.h"
    "${OPENDL_SOURCE_DIR}/prologue.h"
)

set(OPENDL_SOURCES
    ${OPENDL_PUBLIC_HEADERS}
    "${OPENDL_SOURCE_DIR}/common/AbstractRangeManager.h"
    "${OPENDL_SOURCE_DIR}/common/AbstractRangeManager.cpp"
    "${OPENDL_SOURCE_DIR}/common/dlcf.cpp"
    "${OPENDL_SOURCE_DIR}/common/geometry.h"
    "${OPENDL_SOURCE_DIR}/common/geometry.cpp"
    "${OPENDL_SOURCE_DIR}/common/pathstuff.h"
    "${OPENDL_SOURCE_DIR}/common/util.h"
    "${OPENDL_SOURCE_DIR}/common/util.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/opendl.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/util.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/util.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGBitmapContext.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGBitmapContext.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGColor.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGColor.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGColorSpace.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGColorSpace.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGContext.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGContext.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGGradient.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGGradient.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGImage.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGImage.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGPath.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CG/CGPath.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFont.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFont.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFontDescriptor.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFontDescriptor.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFrame.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFrame.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFrameSetter.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTFrameSetter.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTLine.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTLine.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTParagraphStyle.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTParagraphStyle.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTRun.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/classes/CT/CTRun.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/CoreTextAttrManager.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/CoreTextAttrManager.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/CoreTextAttrs.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/CoreTextAttrs.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/ExtendedAttrs.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/ExtendedAttrs.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/MyPangoLayout.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/MyPangoLayout.cpp"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/StringAttrManager.h"
    "${OPENDL_SOURCE_DIR}/multi-cairo/pango-renderer/StringAttrManager.cpp"
)

find_package(PkgConfig REQUIRED)
pkg_check_modules(CAIRO REQUIRED IMPORTED_TARGET cairo)
pkg_check_modules(PANGOCAIRO REQUIRED IMPORTED_TARGET pangocairo)
pkg_check_modules(PANGOFT2 REQUIRED IMPORTED_TARGET pangoft2)
pkg_check_modules(FONTCONFIG REQUIRED IMPORTED_TARGET fontconfig)
pkg_check_modules(FREETYPE2 REQUIRED IMPORTED_TARGET freetype2)
find_package(ICU REQUIRED COMPONENTS uc)

if(NOT TARGET cfminimal)
    add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../deps/CFMinimal" "${CMAKE_CURRENT_BINARY_DIR}/cfminimal")
endif()

add_library(OpenDL SHARED ${OPENDL_SOURCES})

set_target_properties(OpenDL PROPERTIES
    C_VISIBILITY_PRESET hidden
    CXX_VISIBILITY_PRESET hidden
    VISIBILITY_INLINED_HIDDEN YES
)

target_link_options(OpenDL PRIVATE "-Wl,--exclude-libs,ALL")

target_include_directories(OpenDL
    PUBLIC
        $<BUILD_INTERFACE:${OPENDL_SOURCE_DIR}>
        $<INSTALL_INTERFACE:include>
)

target_link_libraries(OpenDL
    PUBLIC
        PkgConfig::CAIRO
    PRIVATE
        cfminimal
        PkgConfig::PANGOCAIRO
        PkgConfig::PANGOFT2
        PkgConfig::FONTCONFIG
        PkgConfig::FREETYPE2
        ICU::uc
)
