cmake_minimum_required(VERSION 3.24)
if(NOT DEFINED CMAKE_EXPORT_COMPILE_COMMANDS AND NOT DEFINED ENV{CMAKE_EXPORT_COMPILE_COMMANDS})
    set(CMAKE_EXPORT_COMPILE_COMMANDS ON CACHE BOOL "Export compiler commands")
endif()
project(ORB_SLAM3 LANGUAGES C CXX)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()
option(ORB_SLAM3_BUILD_EXAMPLES "Build current examples" ON)
option(ORB_SLAM3_BUILD_OLD_EXAMPLES "Build legacy dataset and camera examples" OFF)
option(ORB_SLAM3_WITH_REALSENSE "Build RealSense examples for enabled example sets" OFF)

find_package(OpenCV 5 REQUIRED CONFIG COMPONENTS core imgproc calib features highgui)
find_package(Eigen3 5 REQUIRED CONFIG)
find_package(Boost REQUIRED CONFIG COMPONENTS serialization)
find_package(OpenSSL REQUIRED COMPONENTS Crypto)
find_package(Threads REQUIRED)

if(NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/Thirdparty/Pangolin/CMakeLists.txt")
    message(FATAL_ERROR "Initialize Pangolin with: git submodule update --init Thirdparty/Pangolin")
endif()

function(add_bundled_pangolin)
    set(BUILD_EXAMPLES OFF)
    set(BUILD_TOOLS OFF)
    set(BUILD_TESTS OFF)
    set(BUILD_ASAN OFF)
    set(BUILD_SHARED_LIBS ON)
    set(BUILD_PANGOLIN_PYTHON OFF)
    set(BUILD_PANGOLIN_FFMPEG OFF)
    set(BUILD_PANGOLIN_LIBRAW OFF)
    add_subdirectory(Thirdparty/Pangolin EXCLUDE_FROM_ALL)
    if(CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang")
        # Pangolin v0.9.6 ignores a nodiscard result in its video output driver.
        target_compile_options(pango_video PRIVATE -Wno-error=unused-result)
    endif()
endfunction()

add_bundled_pangolin()

add_subdirectory(Thirdparty/DBoW2)
add_subdirectory(Thirdparty/g2o)
add_subdirectory(Thirdparty/Sophus)
if(SOPHUS_BUILD_TESTS)
    enable_testing()
endif()

add_library(${PROJECT_NAME} SHARED
src/System.cc
src/Tracking.cc
src/LocalMapping.cc
src/LoopClosing.cc
src/ORBextractor.cc
src/ORBmatcher.cc
src/FrameDrawer.cc
src/Converter.cc
src/MapPoint.cc
src/KeyFrame.cc
src/Atlas.cc
src/Map.cc
src/MapDrawer.cc
src/Optimizer.cc
src/Frame.cc
src/KeyFrameDatabase.cc
src/Sim3Solver.cc
src/Viewer.cc
src/ImuTypes.cc
src/G2oTypes.cc
src/CameraModels/Pinhole.cpp
src/CameraModels/KannalaBrandt8.cpp
src/OptimizableTypes.cpp
src/MLPnPsolver.cpp
src/GeometricTools.cc
src/TwoViewReconstruction.cc
src/Config.cc
src/Settings.cc
include/System.h
include/Tracking.h
include/LocalMapping.h
include/LoopClosing.h
include/ORBextractor.h
include/ORBmatcher.h
include/FrameDrawer.h
include/Converter.h
include/MapPoint.h
include/KeyFrame.h
include/Atlas.h
include/Map.h
include/MapDrawer.h
include/Optimizer.h
include/Frame.h
include/KeyFrameDatabase.h
include/Sim3Solver.h
include/Viewer.h
include/ImuTypes.h
include/G2oTypes.h
include/CameraModels/GeometricCamera.h
include/CameraModels/Pinhole.h
include/CameraModels/KannalaBrandt8.h
include/OptimizableTypes.h
include/MLPnPsolver.h
include/GeometricTools.h
include/TwoViewReconstruction.h
include/SerializationUtils.h
include/Config.h
include/Settings.h)

target_compile_features(ORB_SLAM3 PUBLIC cxx_std_17)
target_include_directories(ORB_SLAM3 PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/include
    ${CMAKE_CURRENT_SOURCE_DIR}/include/CameraModels
)
target_link_libraries(ORB_SLAM3
    PUBLIC opencv_core opencv_imgproc opencv_features
           Eigen3::Eigen pango_display pango_plot pango_video
           DBoW2 g2o Sophus::Sophus Boost::serialization
    PRIVATE opencv_calib opencv_highgui OpenSSL::Crypto Threads::Threads
)

if(ORB_SLAM3_BUILD_EXAMPLES OR ORB_SLAM3_BUILD_OLD_EXAMPLES)
    add_subdirectory(Examples)
endif()
