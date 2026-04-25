#!/bin/sh
exec ttyd -W -t "titleFixed=${TOOL_TITLE}" sh -c "while true; do ${TOOL_CMD}; done"
