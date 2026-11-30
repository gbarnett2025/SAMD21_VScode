include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(SAMD21_exploreProTEst_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix s, for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_assemble)
add_library(SAMD21_exploreProTEst_default_default_XC32_assemble OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_assemble})
    SAMD21_exploreProTEst_default_default_XC32_assemble_rule(SAMD21_exploreProTEst_default_default_XC32_assemble)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_assemble>")

endif()

# Handle files with suffix S, for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
add_library(SAMD21_exploreProTEst_default_default_XC32_assembleWithPreprocess OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
    SAMD21_exploreProTEst_default_default_XC32_assembleWithPreprocess_rule(SAMD21_exploreProTEst_default_default_XC32_assembleWithPreprocess)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_assembleWithPreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_compile)
add_library(SAMD21_exploreProTEst_default_default_XC32_compile OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_compile})
    SAMD21_exploreProTEst_default_default_XC32_compile_rule(SAMD21_exploreProTEst_default_default_XC32_compile)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_compile>")

endif()

# Handle files with suffix cpp, for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_compile_cpp)
add_library(SAMD21_exploreProTEst_default_default_XC32_compile_cpp OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_compile_cpp})
    SAMD21_exploreProTEst_default_default_XC32_compile_cpp_rule(SAMD21_exploreProTEst_default_default_XC32_compile_cpp)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_compile_cpp>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_dependentObject)
add_library(SAMD21_exploreProTEst_default_default_XC32_dependentObject OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_dependentObject})
    SAMD21_exploreProTEst_default_default_XC32_dependentObject_rule(SAMD21_exploreProTEst_default_default_XC32_dependentObject)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_dependentObject>")

endif()

# Handle files with suffix elf, for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_bin2hex)
add_library(SAMD21_exploreProTEst_default_default_XC32_bin2hex OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_bin2hex})
    SAMD21_exploreProTEst_default_default_XC32_bin2hex_rule(SAMD21_exploreProTEst_default_default_XC32_bin2hex)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_bin2hex>")

endif()

# Handle files with suffix elf, for group default-XC32
if(SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_objcopy_lss)
add_library(SAMD21_exploreProTEst_default_default_XC32_objcopy_lss OBJECT ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_objcopy_lss})
    SAMD21_exploreProTEst_default_default_XC32_objcopy_lss_rule(SAMD21_exploreProTEst_default_default_XC32_objcopy_lss)
    list(APPEND SAMD21_exploreProTEst_default_library_list "$<TARGET_OBJECTS:SAMD21_exploreProTEst_default_default_XC32_objcopy_lss>")

endif()


# Main target for this project
add_executable(SAMD21_exploreProTEst_default_image_PK0PZC4h ${SAMD21_exploreProTEst_default_library_list})

set_target_properties(SAMD21_exploreProTEst_default_image_PK0PZC4h PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    RUNTIME_OUTPUT_DIRECTORY "${SAMD21_exploreProTEst_default_output_dir}")
target_link_libraries(SAMD21_exploreProTEst_default_image_PK0PZC4h PRIVATE ${SAMD21_exploreProTEst_default_default_XC32_FILE_TYPE_link})
# Add the link options from the rule file.
SAMD21_exploreProTEst_default_link_rule( SAMD21_exploreProTEst_default_image_PK0PZC4h)

# Call bin2hex function from the rule file
SAMD21_exploreProTEst_default_bin2hex_rule(SAMD21_exploreProTEst_default_image_PK0PZC4h)

#Add objcopy steps
SAMD21_exploreProTEst_default_objcopy_lss_rule(SAMD21_exploreProTEst_default_image_PK0PZC4h)

