on_enter_directory() {
  # if [[ -f "$1/.tool-versions" && $(<$1/.tool-versions) == *go* ]]; then
  #   # export GOPATH=$(~/.asdf/shims/go env GOPATH)
  # fi
  if [ -f "$1/go.mod" ]; then
    export GO111MODULE=on
    # export GOPATH=$(~/.asdf/shims/go env GOPATH)
  fi
  if [ -f "$1/Gopkg.toml" ]; then
    export GO111MODULE=off
    # export GOPATH=$(~/.asdf/shims/go env GOPATH)
  fi
  if [ -d "$1/venv" ]; then
    source "$1/venv/bin/activate"
  fi
  if [ -d "$1/.venv" ]; then
    source "$1/.venv/bin/activate"
  fi
  CURRENT_DIR="$(pwd)"
  if [[ "$CURRENT_DIR" == "$Q_SPECIFIC_DIR"* ]] || [[ "$CURRENT_DIR" == "$Q_DIR"* ]]; then
    export GOPRIVATE=$Q_GOPRIVATE
  fi
}

# why: switch account right before gh/acli runs, only when the active one differs
# from the repo git identity; cd stays instant and other shells' switches are respected
_git_account_sync() {
  git rev-parse --git-dir &>/dev/null || return 0
  local want
  case $1 in
  gh)
    want=$(git config user.name)
    [[ -z $want || $want == $(command gh config get -h github.com user 2>/dev/null) ]] ||
      command gh auth switch --user "$want" &>/dev/null
    ;;
  acli)
    local site st
    want=$(git config user.email)
    [[ -n $want ]] || return 0
    # why: optional per-repo key disambiguates when one email has several Atlassian sites
    site=$(git config atlassian.site)
    # why: status (~0.8s) is cheaper than an unconditional switch (~1.6s)
    st=$(command acli auth status 2>/dev/null)
    [[ $st == *"Email: $want"* && (-z $site || $st == *"Site: $site"*) ]] ||
      command acli auth switch --email "$want" ${site:+--site=$site} </dev/null &>/dev/null
    ;;
  esac
}
# invariant: `auth` subcommands skip the sync so manual login/switch is never overridden
gh() { [[ $1 == auth ]] || _git_account_sync gh; command gh "$@"; }
acli() { [[ $1 == auth ]] || _git_account_sync acli; command acli "$@"; }

function recursively_on_enter_directory() {
  local RPATH
  RPATH=$(pwd)
  while [[ "$RPATH" != "/" && "$RPATH" != "" ]]; do
    if [[ -f "$RPATH/.tool-versions" || -f "$RPATH/go.mod" || -f "$RPATH/Gopkg.toml" || -d "$RPATH/venv" || -d "$RPATH/.venv" || -d "$RPATH/.git" ]]; then
      # echo "$RPATH"
      on_enter_directory $RPATH
      break
    fi
    RPATH="${RPATH%/*}"
  done

}

recursively_on_enter_directory
# this function is called every time a change a directory
function chpwd {
  local RPATH=$(pwd)
  on_enter_directory $RPATH
}

# rename-all - Rename all files and directories matching a given name.
#
# Usage: rename-all <old_name> <new_name>
#
# Parameters:
#   old_name  - The current name (or part of the name) of files and directories to be renamed.
#   new_name  - The new name to assign to the files and directories.
#
# Description:
#   This function searches for all files and directories that match the specified
#   old name using the `fd` command. It then renames them to the new name using
#   the `rename` command. Both files and directories are processed.
rename-all() {
  NAME="$1"
  NEW_NAME="$2"

  # Rename directories matching the old name
  fd -t d "$NAME" | xargs -I{} -exec rename "s/$NAME/$NEW_NAME/" '{}' \;

  # Rename files matching the old name
  fd -t f "$NAME" | xargs -I{} -exec rename "s/$NAME/$NEW_NAME/" '{}' \;
}

# git-search-pattern-in-branches - Search for a pattern in all branches of a Git repository.
#
# Usage: git-search-pattern-in-branches <pattern>
#
# Parameters:
#   pattern - The search term or regular expression to look for in the branches.
#
# Description:
#   This function retrieves all local Git branches and searches for the specified
#   pattern within each branch using `git grep`. The results will show occurrences
#   of the pattern along with the corresponding file names and line numbers.
git-search-pattern-in-branches() {
  git branch | cut -c3- | xargs git grep "$1"
}

# list-code-workspaces-by-date - List workspaces with their last modified dates.
#
# Usage: list-code-workspaces-by-date
#
# Description:
#   This function searches for all `workspace.json` files in the
#   `~/.config/Code/User/workspaceStorage` directory, retrieves their
#   last modified date, and extracts the folder information using `jq`.
#   The results are formatted to show the date, folder name, and file path,
#   sorted by date. The output is also saved to a log file at `/tmp/workspaces.log.txt`.
#
list-code-workspaces-by-date() {
  fd -t f workspace.json ~/.config/Code/User/workspaceStorage | while read line; do
    date=$(stat -c %y "$line")
    file=$(jq .folder "$line")
    echo "$date $file $line" | awk '{print $1" "$4" "$5}'
  done | sort -k1 | tee /tmp/workspaces.log.txt
}

# list-directories-by-date - List directories sorted by their last modified date.
#
# Usage: list-directories-by-date <pattern> <path>
#
# Parameters:
#   pattern - The pattern to match directory names (can include wildcards).
#   path    - The directory path where the search should be performed.
#
# Description:
#   This function uses `fd` to find directories matching the specified pattern
#   within the given path. For each matching directory, it retrieves the last
#   modified date using `stat` and outputs the date along with the directory name.
#   The results are then sorted by date.
list-directories-by-date() {
  fd -t d $1 $2 | while read line; do
    date=$(stat -c %y $line)
    echo "$date $line"
  done | sort -k1
}

# make-file - Create a file and its parent directories if they do not exist.
#
# Usage: make-file <file_path>
#
# Parameters:
#   file_path - The path of the file to create, including any necessary parent directories.
#
# Description:
#   This function creates the specified file at the given path. If the parent
#   directories do not already exist, they will be created using `mkdir -p`.
#   After ensuring that the directory structure is in place, it uses `touch`
#   to create the file or update its timestamp if it already exists.
make-file() {
  mkdir -p "$(dirname "$1")" && touch "$1"
}

# find-text - Search for text in files and display matching lines with context.
#
# Usage: find-text <search_text> <?directory>
#
# Parameters:
#   search_text - The text or pattern to search for within the specified files.
#   directory    - The directory or path where the search should be performed. If not provided, the current directory is used.
#
# Description:
#   This function uses `grep` to recursively search for the specified text in
#   the files located in the given directory. It highlights matches and shows
#   the line number of each match. The output is limited to the first 250 characters
#   of each matching line for easier readability.
find-text() {
  if [ $# -lt 2 ]; then
    DIR=$(pwd)
  else
    DIR=$2
  fi

  ag --color --numbers \
     --ignore "vendor" \
     --ignore "env" \
     --ignore "venv" \
     --ignore "node_modules" \
     --ignore ".git" \
     "$1" "$DIR" \
  | awk '{ print substr($0, 1, length($0) < 250 ? length($0) : 250) }'
}
# find-directory - Find directories by name and display their last modified dates.
#
# Usage: find-directory <directory_name>
#
# Parameters:
#   directory_name - The name of the directory to search for within the current directory tree.
#
# Description:
#   This function searches for directories with the specified name starting from the
#   current directory. It uses the `find` command to locate directories matching the
#   provided name, retrieves their last modified dates using `stat`, and formats the
#   output to show the modification date followed by the directory path. The results
#   are sorted by date.

find-directory() {
  find . -name "$1" -prune -exec sh -c "echo -n \"{}\"; stat -c \" %y\" \"{}\"" \; | awk "{print \$2\" \"\$1}" | sort -k1
}

# video2frames - Convert a video file into a series of PNG images.
#
# Usage: video2frames <video_path>
#
# Parameters:
#   video_path - The path to the input video file to be converted into images.
#
# Description:
#   This function uses `ffmpeg` to extract frames from the specified video file
#   and save them as PNG images. The images will be named using a zero-padded
#   numbering format (e.g., `0000000001.png`, `0000000002.png`, etc.).
video2frames() {
  # $1 = video path
  ffmpeg -i "$1" %010d.png
}

# frames2video - Create a video file from a series of PNG images.
#
# Usage: frames2video <output_video_filename> <frames_per_second>
#
# Parameters:
#   output_video_filename - The name of the output video file to be created (with extension).
#   frames_per_second      - The frame rate for the output video.
#
# Description:
#   This function uses `ffmpeg` to compile a series of PNG images into a video file.
#   The images should be named in a way that allows them to be matched by the glob pattern.
#   The output video is encoded using the H.264 codec with a specified frame rate.
frames2video() {
  ffmpeg -r "$2" -f image2 -pattern_type glob -i "*.png" -vcodec libx264 -crf 20 -pix_fmt yuv420p "$1"
}

# cut-video - Cut a segment from a video file using ffmpeg.
#
# Usage: cut-video <input_filename> <start_time> <duration> <output_filename>
#
# Parameters:
#   input_filename  - The path to the input video file to be cut.
#   start_time      - The starting point of the cut in the format HH:MM:SS or seconds.
#   duration        - The duration of the cut segment in the format HH:MM:SS or seconds.
#   output_filename  - The name for the output video file (without extension).
#
# Description:
#   This function uses `ffmpeg` to extract a segment from a specified video file.
#   It takes the input filename, starting time, and duration of the segment to be
#   extracted, and saves it as a new video file. The output filename is specified
#   without an extension, as the function appends ".mp4" automatically.
#
# Example:
#   cut-video "input.mp4" "00:01:30" "00:00:10" "output"
#   # This will extract a 10-second segment starting from 1 minute and 30 seconds
#   # into "input.mp4" and save it as "output.mp4".
cut-video() {
  echo "ffmpeg -hide_banner -i $1 -ss $2 -t $3 -c copy $4.mp4"
  ffmpeg -hide_banner -i "$1" -ss "$2" -t "$3" -c copy "$4.mp4"
}

# get-fps - Calculate and round the average frame rate of a video file.
#
# Usage: get-fps <video_file>
#
# Parameters:
#   video_file - The path to the video file for which to calculate the average frame rate.
#
# Description:
#   This function uses `ffprobe` to extract the average frame rate of the specified
#   video file. It retrieves the frame rate as a fraction and then uses Python to
#   round the value to the nearest integer. The rounded frame rate is printed to the
#   standard output.

get-fps() {
  fraction=$(ffprobe -v error -select_streams v:0 -show_entries stream=avg_frame_rate -of default=nw=1:nk=1 "$1")
  python -c "print(round(${fraction}))"
}

# m3u-download - Download a video stream from an .m3u8 playlist file using ffmpeg.
#
# Usage: m3u-download <m3u8_url> <output_filename>
#
# Parameters:
#   m3u8_url       - The URL of the .m3u8 file containing the video stream playlist.
#   output_filename - The name of the output file where the downloaded video will be saved.
#
# Description:
#   This function uses `ffmpeg` to download a video stream from a specified .m3u8
#   playlist file. It takes the URL of the .m3u8 file as input and saves the
#   downloaded video to the specified output filename. The audio is processed to
#   ensure compatibility with standard formats.
#
# Example:
#   m3u-download "http://example.com/playlist.m3u8" "output.mp4"
#   # This will download the video stream from the specified .m3u8 URL and save
#   # it as "output.mp4".

m3u-download() {
  if [ -f headers.txt ]; then
    headers=$(awk '{print}' ORS='\r\n' headers.txt)
    # echo \"ffmpeg -headers "$headers" -i "$1" -c copy -bsf:a aac_adtstoasc "$2"\"
    echo "ffmpeg -headers \"$headers\" -i \"$1\" -c copy -bsf:a aac_adtstoasc \"$2\""
    ffmpeg -headers "$headers" -i "$1" -c copy -bsf:a aac_adtstoasc "$2"
  else
    echo "ffmpeg -i \"$1\" -c copy -bsf:a aac_adtstoasc \"$2\""
    ffmpeg -i "$1" -c copy -bsf:a aac_adtstoasc "$2"
  fi
}

# print-colors - Display a list of ANSI colors with their corresponding codes.
#
# Usage: print-colors
#
# Description:
#   This function prints out a series of ANSI colors (from 0 to 7) along with
#   their corresponding escape codes. Each color is displayed in its respective
#   color format, allowing users to see how the colors appear in the terminal.

print-colors() {
  for i in {0..7}; do
    echo -e "\e[3${i}m ${i} Color: '\\\033[3${i}m' \e[0m"
  done
}

# docker-compose-build - Build Docker containers using a specified Docker Compose file.
#
# Usage: docker-compose-build <docker_compose_file>
#
# Parameters:
#   docker_compose_file - The path to the Docker Compose file used for building containers.
#
# Description:
#   This function uses `docker compose` to build the services defined in the specified
#   Docker Compose file. It allows users to easily manage container builds without
#   needing to type the full command each time.
#
# Example:
#   docker-compose-build "docker-compose.yml"
#   # This will build the containers defined in "docker-compose.yml".

docker-compose-build() {
  docker compose -f "$1" build
}

# docker-compose-up - Start Docker containers using a specified Docker Compose file.
#
# Usage: docker-compose-up <docker_compose_file>
#
# Parameters:
#   docker_compose_file - The path to the Docker Compose file used for starting containers.
#
# Description:
#   This function uses `docker compose` to start the services defined in the specified
#   Docker Compose file. It simplifies the process of launching containers by providing
#   a shorthand command.
#
# Example:
#   docker-compose-up "docker-compose.yml"
#   # This will start the containers defined in "docker-compose.yml".

docker-compose-up() {
  docker compose -f "$1" up
}

docker-compose-down() {
  docker compose -f "$1" down
}

# pip-install-break - Install Python packages using pip3 with system package break handling.
#
# Usage: pip-install-break <packages>
#
# Parameters:
#   packages - A space-separated list of Python packages to install.
#
# Description:
#   This function uses `pip3` to install the specified Python packages. The `--break-system-packages`
#   option allows installation even if it may conflict with system packages, which can be useful
#   in certain environments where package versions need to be overridden.
#
# Example:
#   pip-install-break "numpy pandas"
#   # This will install the packages "numpy" and "pandas" using pip3.

pip-install-break() {
  pip3 install "$1" --break-system-packages
}

# remove-colors() - Remove ANSI color codes from input
#
# This function processes input text to remove ANSI escape sequences
# that are used for coloring in terminal output. It utilizes the `sed`
# command with a regular expression to match and strip out these codes,
# allowing for cleaner output without any formatting artifacts.
#
# Usage:
#   remove-colors < input_file > output_file
#
# Example:
#   cat colored_output.txt | remove-colors > plain_output.txt
#
# Note:
#   This function is designed to be used in a pipeline or with input redirection.
remove-colors() {
  sed -r "s/\x1B\[[0-9;]*m//g"
}
# Function: copy-with-exclusion
# --------------------------
# Copies files from a source directory to a destination directory while excluding
# specified directories from the copy process. This function utilizes `rsync` for
# efficient file transfer and exclusion handling.
#
# Parameters:
#   source_dir (string): The path to the source directory from which files will be copied.
#   dest_dir (string): The path to the destination directory where files will be copied to.
#   exclude_dirs (array): A list of directory patterns to exclude from the copy process.
#
# Usage:
#   copy-with-exclusion <source_dir> <dest_dir> <exclude_dirs>
#
# Example:
#   copy-with-exclusion /home/user/source /home/user/destination temp cache
#
# Note:
#   - The function uses `rsync` with the `-a` (archive) and `-v` (verbose) options.
#   - The exclude patterns are passed to `rsync` using the --exclude option.
copy-with-exclusion() {
  local source_dir="$1"
  local dest_dir="$2"
  shift 2
  local exclude_dirs=("$@")

  # Build the exclude options for rsync
  local exclude_options=""
  for dir in "${exclude_dirs[@]}"; do
    exclude_options+="--exclude='$dir' "
  done

  # Use rsync to copy while excluding specified directories
  eval "rsync -av $exclude_options '$source_dir/' '$dest_dir/'"
}



get-remote-git-repository() {
    url="$(git config --get remote.origin.url)"

    if [[ -z "$url" ]]; then
        echo "Nenhuma remote.origin.url configurada"
        return 1
    fi

    owner=$(echo "$url" | grep -Po '(?<=:)[^/]+')
    repo=$(echo "$url" | grep -Po '(?<=/)[^/.]+(?=\.git)')

    https_url="https://github.com/${owner}/${repo}"

    echo "$https_url"
}

# Open the remote repository URL in the current branch at the browser.
#
# This function utilizes `git config` to retrieve the remote origin URL,
# performs string substitution to convert the URL to a browsable format,
# and then uses `xdg-open` to launch the default browser with the URL.
open-remote-git-repository-with-branch() {
  https_url=$(get-remote-git-repository)
  branch=$(git rev-parse --abbrev-ref HEAD)
  browsable_url="${https_url}/tree/${branch}"
  echo "Abrindo: $browsable_url"
  xdg-open "$browsable_url" > /dev/null 2>&1
}

open-remote-git-repository-pull-request() {
  https_url=$(get-remote-git-repository)
  branch=$(git rev-parse --abbrev-ref HEAD)
  browsable_url="${https_url}/pull/new/${branch}"
  echo "Abrindo: $browsable_url"
  xdg-open "$browsable_url" > /dev/null 2>&1
}

open-remote-git-repository() {
    https_url=$(get-remote-git-repository)
    echo "Abrindo: $https_url"
    xdg-open "$https_url" > /dev/null 2>&1
}

open-git-diff-branch() {
  if [ -z "$1" ]; then
    echo "Usage: git-diff-branch <branch>"
    return 1
  fi
  https_url=$(get-remote-git-repository)
  branch=$(git rev-parse --abbrev-ref HEAD)
  browsable_url="${https_url}/compare/$1...${branch}"
  echo "Abrindo: $browsable_url"
  xdg-open "$browsable_url" > /dev/null 2>&1
}

git-diff-branch() {
  if [ -z "$1" ]; then
    echo "Usage: git-diff-branch <branch>"
    return 1
  fi
  git diff $1...$branch
}

open-remote-Jira() {
  if git config --get remote.origin.url | grep $Q_JIRA; then
    xdg-open $JIRA_BASE_URL_Q/browse/$(git rev-parse --abbrev-ref HEAD | cut -f2 --delimiter="/") &
  fi
  if git config --get remote.origin.url | grep $L_JIRA; then
    xdg-open $JIRA_BASE_URL_L/browse/$(git rev-parse --abbrev-ref HEAD | cut -f2 --delimiter="/") &
  fi
}

# Split a video file into multiple segments based on specified time intervals.
#
# Usage:
#   split_by_time <input_file> <segment_duration>
#
# Parameters:
#   input_file (string): The path to the video file to be split.
#   segment_duration (string): The duration for each video segment (e.g., "00:05:00" for 5 minutes).
#
# Description:
#   This function uses `ffmpeg` to split the input video file into segments of a specified duration.
#   Each segment is saved as a separate file with a sequential naming pattern (e.g., output_001.mp4).
#
# Example:
#   split_by_time "video.mp4" "00:05:00"
#   # This will split "video.mp4" into 5-minute segments.

split_by_time() {
  ffmpeg -i $1 -c copy -map 0 -segment_time $2 -f segment -reset_timestamps 1 output_%03d.mp4
}

# Join split videos created by split_by_time() into a single video file.
#
# Usage:
#   join_split_videos
#
# Notes:
#   - The function creates a videos.txt file containing the list of split video files.
#   - It then uses ffmpeg to concatenate the split video files into a single output.mp4 file.
join_split_videos() {
  for f in *.mp4; do echo "file '$f'" >>videos.txt; done
  ffmpeg -f concat -i videos.txt -c copy output.mp4
}

# Replace OLD_NAME with NEW_NAME in string NAME.
#
# Args:
#   NAME: The string to modify.
#   OLD_NAME: The substring to replace.
#   NEW_NAME: The substring to replace OLD_NAME with.
#
# Returns:
#   The modified string.
fn-replace() {
  NAME="$1"
  OLD_NAME="$2"
  NEW_NAME="$3"

  echo "$NAME" | sed "s/$OLD_NAME/$NEW_NAME/"
}


jump-to-original-dir(){
  cd $(readlink -f $1)
}

fuzzy-code-workspaces(){
  code $(ws | fzf)
}

# Função helper para criar symlink de um projeto no GOPATH
gopath_link() {
  if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Uso: gopath_link <org> <caminho_projeto>"
    return 1
  fi
  local org="$1"
  local proj_path="$2"
  local proj_name=$(basename "$proj_path")
  mkdir -p "$GOPATH/src/github.com/$org"
  ln -sfn "$proj_path" "$GOPATH/src/github.com/$org/$proj_name"
  echo "✅ Link criado: $GOPATH/src/github.com/$org/$proj_name -> $proj_path"
}


# Sobrescrevendo o comando `dep`
dep() {
  if [[ "$1" == "ensure" ]]; then
    local proj_path=$(pwd)
    if [ -f "$proj_path/Gopkg.toml" ]; then
      local org=$Q_ORG
      local link_path=$GOPATH/src/github.com/$org/$(basename $(pwd))

      echo "📦 Mudando para GOPATH: $link_path"
      cd "$link_path" || return 1
    fi
  fi

  # chama o binário real do dep (do PATH/asdf)
  command dep "$@"
}


copy() {
    local src="$1"

    if [[ ! -f "$src" ]]; then
        echo "Erro: arquivo '$src' não existe."
        return 1
    fi

    if file --mime "$src" | grep -q "text"; then
        # Arquivo de texto → copia conteúdo
        if command -v xclip >/dev/null 2>&1; then
            cat "$src" | xclip -selection clipboard
        elif command -v wl-copy >/dev/null 2>&1; then
            cat "$src" | wl-copy
        else
            echo "Nenhum comando de clipboard encontrado (instale xclip ou wl-clipboard)."
            return 1
        fi
    else
        # Arquivo binário → copia apenas o path
        if command -v xclip >/dev/null 2>&1; then
            echo "$(pwd)/$src" | xclip -selection clipboard
        elif command -v wl-copy >/dev/null 2>&1; then
            echo "$(pwd)/$src" | wl-copy
        else
            echo "Nenhum comando de clipboard encontrado (instale xclip ou wl-clipboard)."
            return 1
        fi
    fi
}
copilot-generate-commit(){
  if [[ -n $(git diff --staged) ]]; then
    local commit_file=".git/COMMIT_EDITMSG"
    yes | gh copilot suggest -t gh "Thoroughly analyze the changes and create a clear and concise commit message in conventional commit format. Don't start the commit message with any words other than: feat, fix, docs, style, refactor, perf, test, or chore. Don't include any emojis. Don't include any Git commands, just the commit text. Ensure the message accurately reflects the changes made.: $(git diff --staged)"
    COMMIT=$(xclip -selection clipboard -o)
    git commit -m "$COMMIT"
  else
    echo "No staged changes to commit."
  fi
}

strip_colors() {
  sed -r "s/\x1B\[[0-9;]*[a-zA-Z]//g"
}

extract_columns() {
  awk -v cols="$*" '
    BEGIN {
      n = split(cols, c, " ")
    }
    NF {
      out = ""
      for (i = 1; i <= n; i++) {
        if (c[i] <= NF) {
          out = out (out ? OFS : "") $c[i]
        }
      }
      print out
    }
  '
}


aria-download() {
  if [ -f headers.txt ]; then
    headers=()
    while IFS= read -r line; do
      headers+=("--header=$line")
    done < headers.txt
    aria2c -x10 -j10 "${headers[@]}" "$1" -o "$2"
  else
    aria2c -x10 -j10 "$1" -o "$2"
  fi
}

loop-video() {
    input="$1"
    output="$2"

    if [[ -z "$input" || -z "$output" ]]; then
        echo "Uso: loop_video input.mp4 output.mp4"
        return 1
    fi

    tmp_reverse="__reverse_temp__.mp4"
    tmp_list="__list_temp__.txt"

    echo "Gerando versão invertida..."
    ffmpeg -y -i "$input" -vf reverse -af areverse "$tmp_reverse"

    echo "Criando lista de concatenação..."
    printf "file '%s'\nfile '%s'\n" "$input" "$tmp_reverse" > "$tmp_list"

    echo "Concatenando..."
    ffmpeg -y -f concat -safe 0 -i "$tmp_list" -c copy "$output"

    echo "Limpando temporários..."
    rm -f "$tmp_reverse" "$tmp_list"

    echo "Loop criado: $output"
}

ghget() {
  local URL="${1:?Usage: ghget <github-url> [output-dir]}"
  local OUTPUT_DIR="${2:-}"

  URL="${URL%/}"
  local stripped="${URL#https://github.com/}"

  local OWNER REPO BRANCH DIR_PATH tree
  OWNER="${stripped%%/*}";      stripped="${stripped#*/}"
  REPO="${stripped%%/*}";       stripped="${stripped#*/}"
  tree="${stripped%%/*}";       stripped="${stripped#*/}"
  BRANCH="${stripped%%/*}";     stripped="${stripped#*/}"
  DIR_PATH="$stripped"

  if [[ -z "$OWNER" || -z "$REPO" || "$tree" != "tree" || -z "$BRANCH" || -z "$DIR_PATH" ]]; then
    echo "Error: URL must be https://github.com/OWNER/REPO/tree/BRANCH/PATH" >&2
    return 1
  fi

  [[ -z "$OUTPUT_DIR" ]] && OUTPUT_DIR="$(basename "$DIR_PATH")"

  echo "Owner:  $OWNER"
  echo "Repo:   $REPO"
  echo "Branch: $BRANCH"
  echo "Path:   $DIR_PATH"
  echo "Output: $OUTPUT_DIR"
  echo ""

  # Method 1: svn (preferred)
  if command -v svn &>/dev/null; then
    local SVN_URL
    if [[ "$BRANCH" == "main" || "$BRANCH" == "master" ]]; then
      SVN_URL="https://github.com/${OWNER}/${REPO}/trunk/${DIR_PATH}"
    else
      SVN_URL="https://github.com/${OWNER}/${REPO}/branches/${BRANCH}/${DIR_PATH}"
    fi
    echo "Using svn export..."
    svn export --force "$SVN_URL" "$OUTPUT_DIR" && echo "Done → $OUTPUT_DIR" && return 0
    echo "svn failed, falling back to curl..." >&2
  fi

  # Method 2: GitHub API + curl
  if ! command -v curl &>/dev/null; then
    echo "Error: neither 'svn' nor 'curl' is available." >&2
    return 1
  fi

  local API_BASE="https://api.github.com/repos/${OWNER}/${REPO}/contents"
  # Uncomment to avoid rate limits or access private repos:
  # local AUTH_HEADER="Authorization: Bearer $GITHUB_TOKEN"

  _ghget_recurse() {
    local api_path="$1" local_path="$2"
    local response

    response=$(curl -sf \
      -H "Accept: application/vnd.github+json" \
      ${AUTH_HEADER:+-H "$AUTH_HEADER"} \
      "${API_BASE}/${api_path}?ref=${BRANCH}") || {
      echo "Error: could not fetch ${api_path}" >&2
      return 1
    }

    mkdir -p "$local_path"

    # Parse JSON entries using python (available on virtually every system)
    echo "$response" | python3 -c "
import sys, json
for entry in json.load(sys.stdin):
    print(entry['type'] + '|' + entry['name'] + '|' + (entry.get('download_url') or ''))
" | while IFS='|' read -r type name dl_url; do
      if [[ "$type" == "file" ]]; then
        echo "  ↓ ${local_path}/${name}"
        curl -sf -L -o "${local_path}/${name}" "$dl_url"
      elif [[ "$type" == "dir" ]]; then
        _ghget_recurse "${api_path}/${name}" "${local_path}/${name}"
      fi
    done
  }

  echo "Using GitHub API + curl..."
  _ghget_recurse "$DIR_PATH" "$OUTPUT_DIR" && echo "Done → $OUTPUT_DIR"
}
copy_env_files() {
  local source_dir="$1"
  local target_dir="$2"

  if [[ ! -d "$source_dir" ]]; then
    echo "Erro: Diretório de origem não existe: $source_dir"
    return 1
  fi

  if [[ ! -d "$target_dir" ]]; then
    echo "Erro: Diretório de destino não existe: $target_dir"
    return 1
  fi

  echo "Copiando arquivos .env* de $source_dir para $target_dir..."
  cd "$source_dir" && find . -name ".env*" -exec cp --parents {} "$target_dir" \;
  echo "Cópia concluída!"
}
git_interactive_checkout(){
  git checkout $(git branch | fzf)
}


git_diff_code() {
  local commit="$1"

    [ -z "$commit" ] && {
        echo "Uso: gitdiffcommit <commit>"
        return 1
    }

    local full_commit
    full_commit=$(git rev-parse "$commit") || return 1

    local parent
    parent=$(git rev-parse "${full_commit}^") || return 1

    git diff --name-only "$parent" "$full_commit" | while read -r file; do
        echo "Comparando $file between $parent and $full_commit"
        local left="/tmp/$$.before.$(basename "$file")"
        local right="/tmp/$$.after.$(basename "$file")"

        git show "${parent}:${file}" > "$left" 2>/dev/null || true
        git show "${full_commit}:${file}" > "$right" 2>/dev/null || true

        if [ -s "$left" ] || [ -s "$right" ]; then
            nohup code --diff "$left" "$right" >/dev/null 2>&1 &
        fi
    done
}

help_alias(){
    if [ -z "$1" ]; then
        echo "Usage: help_alias <alias_name>"
        return 1
    fi
    # find ~ -path ~/.cache -prune -o -type f -name "*.alias.zshrc" -print 2>/dev/null | while read -r file; do
    ls -la ~ | grep alias.zshrc | extract_columns 9 | xargs -I{} echo "$HOME/{}" | while read -r file; do
        cat "$file"
    done | grep "$1" | bat --paging=never -l log
}
open-redroid(){
  docker run -itd --rm --privileged \
    -v redroid11:/data \
    -p 5555:5555 \
    --name redroid11 \
    ronnasayd/redroid:11.0.0_gapps \
    androidboot.redroid_gpu_mode=host \
    androidboot.redroid_width=824 \
    androidboot.redroid_height=1496
  sudo modprobe binder_linux devices="binder,hwbinder,vndbinder"
  sleep 2
  trap 'docker stop redroid11' EXIT
  adb disconnect localhost:5555 2>/dev/null
  adb connect localhost:5555
  sleep 2
  adb -s localhost:5555 shell pm enable com.android.vending
  scrcpy -s localhost:5555 --no-audio
}

open-rss(){
  open $(cat /tmp/rss.txt)
}
ts2date() {
    local t=${1:?usage: ts2date <unix_timestamp>}
    (( ${#t} > 10 )) && t=$((t/1000))
    date -d "@$t" "${2:-+%Y-%m-%d %H:%M:%S %Z}"
}

# hookify - Wrap a command so pre<cmd>/post<cmd> functions run around it automatically.
#
# Usage: hookify <cmd> [<cmd2> ...]
#
# Description:
#   Defines a shell function named <cmd> that shadows the real binary/command.
#   On call, it runs pre<cmd> (if defined) before, the real <cmd> via `command`,
#   then post<cmd> (if defined) after - regardless of exit code. Define hooks as
#   plain functions in ~/.functions.zshrc, e.g.:
#     preclaude() { echo "starting claude..."; }
#     postclaude() { echo "claude exited."; }
#   Then call: hookify claude
#   Now typing `claude ...` runs preclaude, claude, postclaude automatically.
hookify() {
  local cmd
  for cmd in "$@"; do
    eval "
    ${cmd}() {
      local __hookify_pre=\"pre${cmd}\" __hookify_post=\"post${cmd}\"
      command -v \"\$__hookify_pre\" >/dev/null 2>&1 && \"\$__hookify_pre\" \"\$@\"
      command ${cmd} \"\$@\"
      local __hookify_ec=\$?
      command -v \"\$__hookify_post\" >/dev/null 2>&1 && \"\$__hookify_post\" \"\$@\"
      return \$__hookify_ec
    }
    "
  done
}

# preclaude - Pull VS Code IDE-integration env vars from a running VS Code
# process into the current shell, so `claude` can connect to the IDE even
# when launched outside VS Code's integrated terminal (tmux, ssh, another
# terminal).
preclaude() {
  # why: before the SSE early return, so aipp sync runs even inside VS Code.
  [[ -d .claude ]] && command -v aipp >/dev/null 2>&1 && aipp --claude >/dev/null 2>&1

  [[ -n "$CLAUDE_CODE_SSE_PORT" ]] && return 0

  local pid envfile line
  for pid in $(pgrep -f '/code|code-insiders' 2>/dev/null); do
    envfile="/proc/$pid/environ"
    [[ -r "$envfile" ]] || continue
    while IFS= read -r -d '' line; do
      case "$line" in
        CLAUDE_CODE_SSE_PORT=*|VSCODE_GIT_IPC_HANDLE=*|VSCODE_INJECTION=*|TERM_PROGRAM=vscode)
          export "$line"
          ;;
      esac
    done < "$envfile"
    if [[ -n "$CLAUDE_CODE_SSE_PORT" ]]; then
      # why: sem VSCODE_GIT_IPC_HANDLE real nao ha paridade total (doc:
      # vscode-terminal-detection.md); so forca quando achou processo VS Code
      # de verdade, pra nao mentir deteccao com nenhuma IDE rodando.
      export TERM_PROGRAM=vscode
      break
    fi
  done
}
postclaude() {
  # why: ccd sessions live in a throwaway /tmp copy; save the refreshed token back before it is lost.
  # why: calls the script, not the casv alias, because the alias may be sourced after this file.
  if [[ "$CLAUDE_CONFIG_DIR" == /tmp/.claude-* && -n "$CLAUDE_CONFIG_DIR_ORIG" ]]; then
    bash "$AI_PROJECT_ROOT_DIR/scripts/claude.accounts.sh" save "$CLAUDE_CONFIG_DIR_ORIG"
  fi
}

hookify claude

# open-in-obsidian - Open a file or directory in Obsidian through ~/general-vault.
#
# Usage: open-in-obsidian <path>
#
# why: symlink instead of copy, so edits land in the original file.
open-in-obsidian() {
  emulate -L zsh
  local vault="$HOME/general-vault"
  local config="${XDG_CONFIG_HOME:-$HOME/.config}/obsidian/obsidian.json"

  if [[ -z "$1" ]]; then
    echo "Uso: open-in-obsidian <arquivo|diretorio>" >&2
    return 1
  fi
  if [[ ! -e "$1" ]]; then
    echo "Erro: '$1' não existe." >&2
    return 1
  fi

  local cmd
  for cmd in obsidian wmctrl jq; do
    if ! command -v "$cmd" >/dev/null; then
      echo "Erro: '$cmd' não encontrado." >&2
      return 1
    fi
  done

  mkdir -p "$vault" || return 1
  # why: Obsidian only resolves obsidian:// URIs for vaults it already knows.
  if ! jq -e --arg v "$vault" 'any(.vaults[]?; .path == $v)' "$config" &>/dev/null; then
    echo "Erro: abra '$vault' uma vez no Obsidian ('Open folder as vault') e tente de novo." >&2
    return 1
  fi

  local target="${1:A}" real_vault="${vault:A}"
  # why: Obsidian hides dotfiles, so `.specs` is linked as `specs`.
  local name="${${target:t}#.}"
  local link="$vault/$name" other existing

  # invariant: link targets stay disjoint from the vault and from each other,
  # otherwise Obsidian ignores the symlink.
  for existing in "$real_vault" "$vault"/*(N@); do
    other="${existing:A}"
    [[ "$existing" == "$link" && "$other" == "$target" ]] && continue
    if [[ "$target/" == "${other%/}/"* || "$other/" == "${target%/}/"* ]]; then
      echo "Erro: '$target' se sobrepõe a '$other'." >&2
      return 1
    fi
  done

  if [[ ! -L "$link" || "${link:A}" != "$target" ]]; then
    if [[ -e "$link" || -L "$link" ]]; then
      echo "Erro: '$link' já existe." >&2
      return 1
    fi
    ln -s -- "$target" "$link" || return 1
  fi

  {
    local uri="obsidian://open?vault=${vault:t}"
    [[ -f "$target" ]] && uri+="&file=$(jq -rn --arg n "$name" '$n|@uri')"
    obsidian "$uri" &>/dev/null &!

    # why: the Obsidian process outlives this window when other vaults are
    # open, so closing is tracked by window id.
    local win="" i
    for i in {1..60}; do
      win=$(wmctrl -l | awk -v t=" - ${vault:t} - Obsidian" 'index($0, t) { print $1; exit }')
      [[ -n "$win" ]] && break
      sleep 0.5
    done
    if [[ -z "$win" ]]; then
      echo "Erro: a janela do Obsidian não abriu." >&2
      return 1
    fi
    while wmctrl -l | grep -q "^$win "; do sleep 1; done
    # hazard: Obsidian may still be flushing the last edit through the link.
    sleep 1
  } always {
    # hazard: no -r and no trailing slash, so only the link can be removed.
    [[ -L "$link" ]] && rm -f -- "$link"
  }
}

# Open an interactive shell in a running Docker container: dsh <container> [shell]
docker-shell() {
  docker exec -it "$1" "${2:-sh}"
}

# Delete paths under /tmp or /var/tmp permanently, send everything else to trash: rm <paths>
# why: trash-cli cannot trash across volumes (/tmp is on /, Trash on /home), so rm in /tmp failed.
trash-or-rm() {
  local -a opts tmp keep
  local arg end=0 rc=0
  for arg in "$@"; do
    if (( ! end )) && [[ $arg == -- ]]; then end=1
    elif (( ! end )) && [[ $arg == -?* ]]; then opts+=("$arg")
    elif [[ ${arg:a} == (/tmp|/var/tmp)/* ]]; then tmp+=("$arg")
    else keep+=("$arg"); fi
  done
  (( $#tmp + $#keep )) || { trash "$@"; return; }
  (( $#tmp )) && { command rm "${opts[@]}" -- "${tmp[@]}" || rc=$?; }
  (( $#keep )) && { trash "${opts[@]}" -- "${keep[@]}" || rc=$?; }
  return rc
}
