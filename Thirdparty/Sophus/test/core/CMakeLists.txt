# Tests to run
SET( TEST_SOURCES test_common test_so2 test_se2 test_rxso2 test_sim2 test_so3 test_se3 test_rxso3 test_sim3 test_velocities test_geometry)

FOREACH(test_src ${TEST_SOURCES})
  ADD_EXECUTABLE( ${test_src} ${test_src}.cpp tests.hpp ../../sophus/test_macros.hpp)
  target_link_libraries(${test_src} PRIVATE sophus)
  if(sophus_ceres_target)
      target_link_libraries(${test_src} PRIVATE ${sophus_ceres_target})
      target_compile_definitions(${test_src} PRIVATE SOPHUS_CERES)
      if(sophus_ceres_legacy_include_dirs)
          target_include_directories(${test_src} SYSTEM PRIVATE ${sophus_ceres_legacy_include_dirs})
      endif()
  endif()
  ADD_TEST( ${test_src} ${test_src} )
ENDFOREACH(test_src)


