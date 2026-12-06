find_package(OpenCV 4.4 REQUIRED CONFIG COMPONENTS imgcodecs)

set(dataset_examples
    RGB-D/rgbd_tum.cc
    Stereo/stereo_kitti.cc
    Stereo/stereo_euroc.cc
    Stereo/stereo_tum_vi.cc
    Monocular/mono_tum.cc
    Monocular/mono_kitti.cc
    Monocular/mono_euroc.cc
    Monocular/mono_tum_vi.cc
    Monocular-Inertial/mono_inertial_euroc.cc
    Monocular-Inertial/mono_inertial_tum_vi.cc
    Stereo-Inertial/stereo_inertial_euroc.cc
    Stereo-Inertial/stereo_inertial_tum_vi.cc
)
set(realsense_examples
    RGB-D/rgbd_realsense_D435i.cc
    RGB-D-Inertial/rgbd_inertial_realsense_D435i.cc
    Stereo/stereo_realsense_t265.cc
    Stereo/stereo_realsense_D435i.cc
    Monocular/mono_realsense_t265.cc
    Monocular/mono_realsense_D435i.cc
    Monocular-Inertial/mono_inertial_realsense_t265.cc
    Monocular-Inertial/mono_inertial_realsense_D435i.cc
    Stereo-Inertial/stereo_inertial_realsense_t265.cc
    Stereo-Inertial/stereo_inertial_realsense_D435i.cc
)
set(realsense_recorders
    Calibration/recorder_realsense_D435i.cc
    Calibration/recorder_realsense_T265.cc
)

if(ORB_SLAM3_WITH_REALSENSE)
    find_package(realsense2 REQUIRED CONFIG)
endif()

function(add_slam_examples directory suffix)
    foreach(source IN LISTS ARGN)
        get_filename_component(name "${source}" NAME_WE)
        get_filename_component(group "${source}" DIRECTORY)
        set(target "${name}${suffix}")
        add_executable(${target} "../${directory}/${source}")
        if(source IN_LIST realsense_recorders)
            target_compile_features(${target} PRIVATE cxx_std_17)
            target_link_libraries(${target} PRIVATE
                opencv_core opencv_imgproc opencv_highgui opencv_imgcodecs
                Threads::Threads
            )
        else()
            target_link_libraries(${target} PRIVATE
                ORB_SLAM3 opencv_calib3d opencv_highgui opencv_imgcodecs Threads::Threads
            )
            # Select the standard steady_clock branch in the example sources.
            target_compile_definitions(${target} PRIVATE COMPILEDWITHC11)
        endif()
        set_target_properties(${target} PROPERTIES
            RUNTIME_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/${directory}/${group}"
        )
        if(source IN_LIST realsense_examples OR source IN_LIST realsense_recorders)
            target_link_libraries(${target} PRIVATE realsense2::realsense2)
        endif()
    endforeach()
endfunction()

if(ORB_SLAM3_BUILD_EXAMPLES)
    add_slam_examples(Examples "" ${dataset_examples})
    if(ORB_SLAM3_WITH_REALSENSE)
        add_slam_examples(Examples "" ${realsense_examples} ${realsense_recorders})
    endif()
endif()
if(ORB_SLAM3_BUILD_OLD_EXAMPLES)
    add_slam_examples(Examples_old "_old" ${dataset_examples})
    if(ORB_SLAM3_WITH_REALSENSE)
        add_slam_examples(Examples_old "_old" ${realsense_examples})
    endif()
endif()
