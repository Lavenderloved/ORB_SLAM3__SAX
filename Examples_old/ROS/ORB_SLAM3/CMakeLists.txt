cmake_minimum_required(VERSION 3.24)
project(ORB_SLAM3 LANGUAGES C CXX)

set(rosbuild_config "$ENV{ROS_ROOT}/core/rosbuild/rosbuild.cmake")
if(NOT EXISTS "${rosbuild_config}")
    message(FATAL_ERROR "Source a ROS 1 environment with rosbuild before configuring the legacy ROS nodes.")
endif()

set(ORB_SLAM3_BUILD_EXAMPLES OFF)
set(ORB_SLAM3_BUILD_OLD_EXAMPLES OFF)
find_package(OpenCV 4.4 REQUIRED CONFIG COMPONENTS calib3d highgui)
find_package(Threads REQUIRED)
add_subdirectory(../../.. orb_slam3 EXCLUDE_FROM_ALL)

include("${rosbuild_config}")
rosbuild_init()
set(EXECUTABLE_OUTPUT_PATH "${CMAKE_CURRENT_BINARY_DIR}/bin")

# Node for monocular camera
rosbuild_add_executable(Mono
src/ros_mono.cc
)

target_link_libraries(Mono
ORB_SLAM3
)

# Node for monocular camera (Augmented Reality Demo)
rosbuild_add_executable(MonoAR
src/AR/ros_mono_ar.cc
src/AR/ViewerAR.h
src/AR/ViewerAR.cc
)

target_link_libraries(MonoAR
ORB_SLAM3 opencv_highgui
)

# Node for stereo camera
rosbuild_add_executable(Stereo
src/ros_stereo.cc
)

target_link_libraries(Stereo
ORB_SLAM3 opencv_calib3d
)

# Node for RGB-D camera
rosbuild_add_executable(RGBD
src/ros_rgbd.cc
)

target_link_libraries(RGBD
ORB_SLAM3
)

# Node for monocular-inertial camera
rosbuild_add_executable(Mono_Inertial
src/ros_mono_inertial.cc
)

target_link_libraries(Mono_Inertial
ORB_SLAM3 Threads::Threads
)

# Node for stereo-inertial camera
rosbuild_add_executable(Stereo_Inertial
src/ros_stereo_inertial.cc
)

target_link_libraries(Stereo_Inertial
ORB_SLAM3 opencv_calib3d Threads::Threads
)
