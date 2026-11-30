set(DEPENDENT_MP_BIN2HEXSAMD21_exploreProTEst_default_PK0PZC4h "c:/Program Files/Microchip/xc32/v5.00/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFSAMD21_exploreProTEst_default_PK0PZC4h ${CMAKE_CURRENT_LIST_DIR}/../../../../out/SAMD21_exploreProTEst/default.elf)
set(DEPENDENT_TARGET_DIRSAMD21_exploreProTEst_default_PK0PZC4h ${CMAKE_CURRENT_LIST_DIR}/../../../../out/SAMD21_exploreProTEst)
set(DEPENDENT_BYPRODUCTSSAMD21_exploreProTEst_default_PK0PZC4h ${DEPENDENT_TARGET_DIRSAMD21_exploreProTEst_default_PK0PZC4h}/${sourceFileNameSAMD21_exploreProTEst_default_PK0PZC4h}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRSAMD21_exploreProTEst_default_PK0PZC4h}/${sourceFileNameSAMD21_exploreProTEst_default_PK0PZC4h}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXSAMD21_exploreProTEst_default_PK0PZC4h} --image ${DEPENDENT_DEPENDENT_TARGET_ELFSAMD21_exploreProTEst_default_PK0PZC4h} --image-generated-c ${sourceFileNameSAMD21_exploreProTEst_default_PK0PZC4h}.c --image-generated-h ${sourceFileNameSAMD21_exploreProTEst_default_PK0PZC4h}.h --image-copy-mode ${modeSAMD21_exploreProTEst_default_PK0PZC4h} --image-offset ${addressSAMD21_exploreProTEst_default_PK0PZC4h} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRSAMD21_exploreProTEst_default_PK0PZC4h}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFSAMD21_exploreProTEst_default_PK0PZC4h})
add_custom_target(
    dependent_produced_source_artifactSAMD21_exploreProTEst_default_PK0PZC4h 
    DEPENDS ${DEPENDENT_TARGET_DIRSAMD21_exploreProTEst_default_PK0PZC4h}/${sourceFileNameSAMD21_exploreProTEst_default_PK0PZC4h}.c
    )
