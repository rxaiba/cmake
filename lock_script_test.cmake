cmake_minimum_required(VERSION 3.25)

set(lock_file "${CMAKE_CURRENT_LIST_DIR}/file.lock")

while(TRUE)
  file(LOCK "${lock_file}" TIMEOUT 0)
  message("${NAME} locked")
  execute_process(COMMAND ${CMAKE_COMMAND} -E sleep 5 COMMAND_ERROR_IS_FATAL ANY)
  message("${NAME} unlocking")
  file(LOCK "${lock_file}" RELEASE)
endwhile()
