cmake_minimum_required(VERSION 3.24)
project(DBoW2 LANGUAGES CXX)

if(NOT TARGET opencv_core)
    find_package(OpenCV 4.4 REQUIRED CONFIG COMPONENTS core)
endif()

if(NOT TARGET Boost::serialization)
    find_package(Boost REQUIRED CONFIG COMPONENTS serialization)
endif()

set(HDRS_DBOW2
  DBoW2/BowVector.h
  DBoW2/FORB.h 
  DBoW2/FClass.h       
  DBoW2/FeatureVector.h
  DBoW2/ScoringObject.h   
  DBoW2/TemplatedVocabulary.h)
set(SRCS_DBOW2
  DBoW2/BowVector.cpp
  DBoW2/FORB.cpp      
  DBoW2/FeatureVector.cpp
  DBoW2/ScoringObject.cpp)

set(HDRS_DUTILS
  DUtils/Random.h
  DUtils/Timestamp.h)
set(SRCS_DUTILS
  DUtils/Random.cpp
  DUtils/Timestamp.cpp)


add_library(DBoW2 SHARED ${SRCS_DBOW2} ${SRCS_DUTILS} ${HDRS_DBOW2} ${HDRS_DUTILS})
target_compile_features(DBoW2 PUBLIC cxx_std_17)
target_include_directories(DBoW2 PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(DBoW2 PUBLIC opencv_core Boost::serialization)
