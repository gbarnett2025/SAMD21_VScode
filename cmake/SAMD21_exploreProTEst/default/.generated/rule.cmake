# The following functions contains all the flags passed to the different build stages.

set(PACK_REPO_PATH "C:/Users/gbarnett/.mchp_packs" CACHE PATH "Path to the root of a pack repository.")

function(SAMD21_exploreProTEst_default_default_XC32_assemble_rule target)
    set(options
        "-g"
        "${ASSEMBLER_PRE}"
        "-mprocessor=ATSAMD21J18A"
        "-Wa,--defsym=__MPLAB_BUILD=1${MP_EXTRA_AS_POST}"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAMD21_DFP/3.9.287/samd21a")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
endfunction()
function(SAMD21_exploreProTEst_default_default_XC32_assembleWithPreprocess_rule target)
    set(options
        "-x"
        "assembler-with-cpp"
        "-g"
        "${MP_EXTRA_AS_PRE}"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAMD21_DFP/3.9.287/samd21a"
        "-mprocessor=ATSAMD21J18A"
        "-Wa,--defsym=__MPLAB_BUILD=1${MP_EXTRA_AS_POST}")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
endfunction()
function(SAMD21_exploreProTEst_default_default_XC32_compile_rule target)
    set(options
        "-g"
        "${CC_PRE}"
        "-x"
        "c"
        "-c"
        "-mprocessor=ATSAMD21J18A"
        "-ffunction-sections"
        "-fdata-sections"
        "-O1"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAMD21_DFP/3.9.287/samd21a")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
    target_include_directories(${target}
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/config/default"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/packs/ATSAMD21J18A_DFP"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/packs/CMSIS"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/packs/CMSIS/CMSIS/Core/Include"
        PRIVATE "${PACK_REPO_PATH}/ARM/CMSIS/6.4.0/CMSIS/Core/Include")
endfunction()
function(SAMD21_exploreProTEst_default_default_XC32_compile_cpp_rule target)
    set(options
        "-g"
        "${CC_PRE}"
        "-mprocessor=ATSAMD21J18A"
        "-frtti"
        "-fexceptions"
        "-fno-check-new"
        "-fenforce-eh-specs"
        "-ffunction-sections"
        "-O1"
        "-fno-common"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAMD21_DFP/3.9.287/samd21a")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
    target_include_directories(${target}
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/config/default"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/packs/ATSAMD21J18A_DFP"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/packs/CMSIS"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../config.mcc/src/packs/CMSIS/CMSIS/Core/Include"
        PRIVATE "${PACK_REPO_PATH}/ARM/CMSIS/6.4.0/CMSIS/Core/Include")
endfunction()
function(SAMD21_exploreProTEst_default_dependentObject_rule target)
    set(options
        "-mprocessor=ATSAMD21J18A"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAMD21_DFP/3.9.287/samd21a")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
endfunction()
function(SAMD21_exploreProTEst_default_link_rule target)
    set(options
        "-g"
        "${MP_EXTRA_LD_PRE}"
        "-mprocessor=ATSAMD21J18A"
        "-mno-device-startup-code"
        "-Wl,--defsym=__MPLAB_BUILD=1${MP_EXTRA_LD_POST},--script=${SAMD21_exploreProTEst_default_LINKER_SCRIPT},--defsym=_min_heap_size=512,--gc-sections,-Map=mem.map,--report-mem,--memorysummary,memoryfile.xml"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAMD21_DFP/3.9.287/samd21a")
    list(REMOVE_ITEM options "")
    target_link_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
endfunction()
function(SAMD21_exploreProTEst_default_bin2hex_rule target)
    add_custom_target(
        SAMD21_exploreProTEst_default_Bin2Hex ALL
        COMMAND ${MP_BIN2HEX} ${SAMD21_exploreProTEst_default_image_name}
        DEPENDS "${SAMD21_exploreProTEst_default_output_dir}/${SAMD21_exploreProTEst_default_image_name}"
        WORKING_DIRECTORY ${SAMD21_exploreProTEst_default_output_dir}
        BYPRODUCTS "${SAMD21_exploreProTEst_default_output_dir}/${SAMD21_exploreProTEst_default_image_base_name}.hex"
        COMMENT "Convert build file to .hex")
    add_dependencies(SAMD21_exploreProTEst_default_Bin2Hex ${target})
endfunction()
function(SAMD21_exploreProTEst_default_objcopy_lss_rule target)
    add_custom_command(
        TARGET ${target}
        POST_BUILD
        COMMAND ${OBJDUMP}
        ARGS --disassemble --wide --demangle --line-numbers --section-headers --source ${SAMD21_exploreProTEst_default_image_name} > ${SAMD21_exploreProTEst_default_image_base_name}.lss
        WORKING_DIRECTORY ${SAMD21_exploreProTEst_default_output_dir})
endfunction()
