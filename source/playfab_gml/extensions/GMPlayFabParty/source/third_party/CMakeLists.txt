cmake_minimum_required(VERSION 3.18)

add_library(ext_third_party INTERFACE)
target_compile_definitions(ext_third_party INTERFACE HAVE_THIRDPARTY_FEATURE=1)

set(_EXT_TP_RUNTIME_DLLS "")
set(_MAP_REL_CONFIGS "Release")

function(_ext_tp_append_runtime)
  foreach(_f IN LISTS ARGN)
    if(_f)
      list(APPEND _EXT_TP_RUNTIME_DLLS "${_f}")
    endif()
  endforeach()
  set(_EXT_TP_RUNTIME_DLLS
      "${_EXT_TP_RUNTIME_DLLS}"
      PARENT_SCOPE)
endfunction()

# =============================================================================
# PlayFab Party SDK
# =============================================================================
# Resolve the SDK location relative to this file so the build is portable across
# machines/checkouts. From <repo>/source/playfab_gml/extensions/GMPlayFabParty/
# source/third_party, the SDK lives at <repo>/source/playfab_sdk (five levels up).
get_filename_component(_PLAYFAB_SDK_BASE_DEFAULT "${CMAKE_CURRENT_LIST_DIR}/../../../../../playfab_sdk" ABSOLUTE)

set(PLAYFAB_SDK_ROOT "${_PLAYFAB_SDK_BASE_DEFAULT}" CACHE PATH "Path to PlayFab SDK root")

message(STATUS "PLAYFAB_SDK_ROOT = ${PLAYFAB_SDK_ROOT}")

# =============================================================================
# Windows
# =============================================================================
if(WIN32)
  message(STATUS "Windows: linking PlayFab Party PartyWin.dll (x64 release only)")

  set(_PLAYFAB_INCLUDE_DIR "${PLAYFAB_SDK_ROOT}/Microsoft.PlayFab.Party.Cpp.Windows/include")
  set(_PLAYFAB_LIB_DIR "${PLAYFAB_SDK_ROOT}/Microsoft.PlayFab.Party.Cpp.Windows/lib/x64/release")
  set(_PLAYFAB_DLL "${_PLAYFAB_LIB_DIR}/PartyWin.dll")
  set(_PLAYFAB_LIB "${_PLAYFAB_LIB_DIR}/PartyWin.lib")

  if(NOT EXISTS "${_PLAYFAB_INCLUDE_DIR}/Party.h")
    message(FATAL_ERROR
      "Missing PlayFab Party Windows header:\n"
      "  ${_PLAYFAB_INCLUDE_DIR}/Party.h\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  if(NOT EXISTS "${_PLAYFAB_LIB}")
    message(FATAL_ERROR
      "Missing PlayFab Party Windows import lib:\n"
      "  ${_PLAYFAB_LIB}\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  if(NOT EXISTS "${_PLAYFAB_DLL}")
    message(FATAL_ERROR
      "Missing PlayFab Party Windows DLL:\n"
      "  ${_PLAYFAB_DLL}\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  target_include_directories(ext_third_party INTERFACE "${_PLAYFAB_INCLUDE_DIR}")

  # Link ONLY the import library (.lib). Do NOT link the DLL.
  target_link_libraries(ext_third_party INTERFACE "${_PLAYFAB_LIB}")

  # Package the runtime DLL next to the runner/game (do not link it)
  _ext_tp_append_runtime("${_PLAYFAB_DLL}")

# =============================================================================
# Apple (macOS and iOS)
# =============================================================================
elseif(APPLE)
  set(_IS_IOS FALSE)
  set(_IS_MACOS FALSE)

  if(CMAKE_OSX_SYSROOT MATCHES "iphone")
    set(_IS_IOS TRUE)
  else()
    set(_IS_MACOS TRUE)
  endif()

  if(_IS_MACOS)
    message(STATUS "macOS: linking PlayFab Party framework")

    set(_PLAYFAB_FRAMEWORK "${PLAYFAB_SDK_ROOT}/PlayFabPartyMac.framework")
    set(_PLAYFAB_HEADERS "${_PLAYFAB_FRAMEWORK}/Versions/A/Headers")

    if(NOT EXISTS "${_PLAYFAB_HEADERS}/Party.h")
      message(FATAL_ERROR
        "Missing PlayFab Party macOS framework headers:\n"
        "  ${_PLAYFAB_HEADERS}/Party.h\n"
        "Check PLAYFAB_SDK_ROOT:\n"
        "  ${PLAYFAB_SDK_ROOT}")
    endif()

    add_library(PlayFab::Party SHARED IMPORTED GLOBAL)
    set_target_properties(PlayFab::Party PROPERTIES
      IMPORTED_LOCATION "${_PLAYFAB_FRAMEWORK}/Versions/A/PlayFabPartyMac"
    )

    # the sources include <Party_c.h> directly, as on Windows; the binary is named by its real path
    # (a checkout made on Windows turns the framework's symlinks into small text files)
    target_include_directories(ext_third_party INTERFACE "${_PLAYFAB_HEADERS}")
    target_link_libraries(ext_third_party INTERFACE PlayFab::Party)

    _ext_tp_append_runtime("${_PLAYFAB_FRAMEWORK}/Versions/A/PlayFabPartyMac")
  endif()

  if(_IS_IOS)
    # GMPlayFabParty is a static library on iOS: only the headers are needed here. The app links Microsoft's
    # PlayFabParty.xcframework itself (the extension's iOS framework entry, iOSSourceFromMac/PlayFabParty.zip,
    # which tools/fetch_party_sdk.py puts there). Both slices carry the same headers.
    message(STATUS "iOS: PlayFab Party headers from PlayFabParty.xcframework")

    set(_PLAYFAB_INCLUDE_DIR "${PLAYFAB_SDK_ROOT}/PlayFabParty.xcframework/ios-arm64/PlayFabParty.framework/Headers")

    if(NOT EXISTS "${_PLAYFAB_INCLUDE_DIR}/Party.h")
      message(FATAL_ERROR
        "Missing PlayFab Party iOS header:\n"
        "  ${_PLAYFAB_INCLUDE_DIR}/Party.h\n"
        "Run tools/fetch_party_sdk.py, or check PLAYFAB_SDK_ROOT:\n"
        "  ${PLAYFAB_SDK_ROOT}")
    endif()

    target_include_directories(ext_third_party INTERFACE "${_PLAYFAB_INCLUDE_DIR}")
  endif()

# =============================================================================
# Android
# =============================================================================
elseif(ANDROID)
  message(STATUS "Android: ABI = ${CMAKE_ANDROID_ARCH_ABI}")

  set(_PLAYFAB_ANDROID_INCLUDE_DIR "${PLAYFAB_SDK_ROOT}/PlayFabParty.Android.Release/include")
  set(_PLAYFAB_ANDROID_SO
      "${PLAYFAB_SDK_ROOT}/PlayFabParty.Android.Release/${CMAKE_ANDROID_ARCH_ABI}/libparty.so")
  set(_PLAYFAB_ANDROID_AAR
      "${PLAYFAB_SDK_ROOT}/PlayFabParty.Android.Release/libparty-full-release.aar")

  if(NOT EXISTS "${_PLAYFAB_ANDROID_INCLUDE_DIR}/Party.h")
    message(FATAL_ERROR
      "Missing PlayFab Party Android header:\n"
      "  ${_PLAYFAB_ANDROID_INCLUDE_DIR}/Party.h\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  if(NOT EXISTS "${_PLAYFAB_ANDROID_SO}")
    message(FATAL_ERROR
      "Missing PlayFab Party Android .so for ABI '${CMAKE_ANDROID_ARCH_ABI}':\n"
      "  ${_PLAYFAB_ANDROID_SO}\n"
      "Supported ABIs: arm64-v8a, x86_64")
  endif()

  if(NOT EXISTS "${_PLAYFAB_ANDROID_AAR}")
    message(FATAL_ERROR
      "Missing PlayFab Party Android AAR:\n"
      "  ${_PLAYFAB_ANDROID_AAR}\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  set(EXT_TP_ANDROID_AAR "${_PLAYFAB_ANDROID_AAR}" PARENT_SCOPE)

  target_include_directories(ext_third_party INTERFACE "${_PLAYFAB_ANDROID_INCLUDE_DIR}")

  # Party_c.h / PartyTypes.h use Windows SAL annotations (_Return_type_success_,
  # _Null_terminated_, __stdcall, etc.) that only become no-ops if PartyPal.h is
  # parsed first. Neither header includes it, so force it in ahead of every TU.
  #
  # The Android SDK's PartyImpl.h also only includes <Party_c.h> (unlike the
  # Windows SDK, whose PartyImpl.h includes <Party.h>), so the Party:: class
  # forward declarations and typedefs (PartyLocalUser, PartyEndpointArray, ...)
  # that PartyImpl.h depends on are never declared. Force <Party.h> in too.
  #
  # Both headers also assume fixed-width types (uint8_t, uint32_t, ...) are
  # already visible, normally pulled in transitively elsewhere in the Windows
  # SDK's include chain. Forcing them in first means nothing has included
  # <cstdint> yet, so force that in ahead of everything else.
  target_compile_options(ext_third_party INTERFACE
    "SHELL:-include \"cstdint\""
    "SHELL:-include \"${_PLAYFAB_ANDROID_INCLUDE_DIR}/PartyPal.h\""
    "SHELL:-include \"${_PLAYFAB_ANDROID_INCLUDE_DIR}/Party.h\""
  )

  target_link_libraries(ext_third_party INTERFACE "${_PLAYFAB_ANDROID_SO}")

  _ext_tp_append_runtime("${_PLAYFAB_ANDROID_SO}")

# =============================================================================
# Linux (desktop only)
# =============================================================================
elseif(UNIX AND NOT APPLE AND NOT ANDROID)
  message(STATUS "Linux: linking PlayFab Party libParty.so")

  set(_PLAYFAB_INCLUDE_DIR "${PLAYFAB_SDK_ROOT}/Microsoft.PlayFab.Party.Cpp.Linux.Release/include")
  set(_PLAYFAB_SO "${PLAYFAB_SDK_ROOT}/Microsoft.PlayFab.Party.Cpp.Linux.Release/bin/libParty.so")

  if(NOT EXISTS "${_PLAYFAB_INCLUDE_DIR}/Party.h")
    message(FATAL_ERROR
      "Missing PlayFab Party Linux header:\n"
      "  ${_PLAYFAB_INCLUDE_DIR}/Party.h\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  if(NOT EXISTS "${_PLAYFAB_SO}")
    message(FATAL_ERROR
      "Missing PlayFab Party Linux shared lib:\n"
      "  ${_PLAYFAB_SO}\n"
      "Check PLAYFAB_SDK_ROOT:\n"
      "  ${PLAYFAB_SDK_ROOT}")
  endif()

  target_include_directories(ext_third_party INTERFACE "${_PLAYFAB_INCLUDE_DIR}")

  add_library(PlayFab::Party SHARED IMPORTED GLOBAL)
  set_target_properties(PlayFab::Party PROPERTIES
    IMPORTED_LOCATION "${_PLAYFAB_SO}"
    MAP_IMPORTED_CONFIG_RELWITHDEBINFO "${_MAP_REL_CONFIGS}"
    MAP_IMPORTED_CONFIG_MINSIZEREL "${_MAP_REL_CONFIGS}"
  )

  target_link_libraries(ext_third_party INTERFACE PlayFab::Party)

  _ext_tp_append_runtime("${_PLAYFAB_SO}")
endif()

# Export to parent
set(EXT_TP_RUNTIME_DLLS "${_EXT_TP_RUNTIME_DLLS}" PARENT_SCOPE)
