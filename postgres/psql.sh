#!/bin/sh
TTY_ARGS=""
if [ -t 0 ]; then
	TTY_ARGS="-i"
	if [ -t 1 ]; then
		TTY_ARGS="-it"
	fi
fi
exec docker exec $TTY_ARGS postgres psql -U postgres  "$@"
