#!/bin/bash
# shellcheck source=/dev/null
source "$HOME/.config/conky/MyMimosa/python/.venv/bin/activate"
# why: conky re-reads these outputs via execi/if_existing, so startup need not wait for them
/bin/bash -c "$HOME/.config/conky/MyMimosa/scripts/my.download.sh" &> /dev/null &
/bin/bash -c "$HOME/.config/conky/MyMimosa/calendar.sh" &> /dev/null &
"$HOME/.asdf/shims/uv" run "$HOME/.config/conky/MyMimosa/python/rss_parser.py" &> /dev/null &

killall conky

sleep 10s
conky -c "$HOME/.config/conky/MyMimosa/Mimosa.conf" &> /dev/null &
# conky -c $HOME/.config/conky/MyMimosa/Mimosa.conf
exit
