# Remove aliases
unalias gcb

# Custom function aliases
alias gdbr="git-diff-branch" # (FN) Show the comparison between current branch and another branch in the terminal (~/.functions.zshrc)
alias ogdb="open-git-diff-branch" # (FN) Open the comparison between current branch and another branch in the browser (~/.functions.zshrc)
alias ogr="open-remote-git-repository" # (Fn) Open remote repository URL in default browser (~/.functions.zshrc)
alias ogrb="open-remote-git-repository-with-branch" # (Fn) Open remote repository URL in current branch at browser (~/.functions.zshrc)
alias ogrpr="open-remote-git-repository-pull-request" # (Fn) Open remote repository URL for creating a pull request in browser (~/.functions.zshrc)
alias orj="open-remote-Jira" # (Fn) Open remote Jira task by branch (~/.functions.zshrc)
alias dcb="docker-compose-build" # (Fn) Build Docker containers using a specified Docker Compose file: dcb <docker_compose_file> (~/.functions.zshrc)
alias dcu="docker-compose-up" # (Fn) Start Docker containers using a specified Docker Compose file: dcu <docker_compose_file> (~/.functions.zshrc)
alias dcd="docker-compose-down" # (Fn) Down Docker containers using a specified Docker Compose file: dcd <docker_compose_file> (~/.functions.zshrc)
alias ra="rename-all" # (Fn) Rename all files and directories matching a given name: ra <old_name> <new_name> (~/.functions.zshrc)
alias gspb="git-search-pattern-in-branches" # (Fn) Search for a pattern in all branches of a Git repository: gspb <pattern> (~/.functions.zshrc)
alias lcwd="list-code-workspaces-by-date" # (Fn) List workspaces with their last modified dates (~/.functions.zshrc)
alias lsdd="list-directories-by-date" # (Fn) List directories sorted by their last modified date: lsdd <pattern> <path> (~/.functions.zshrc)
alias mf="make-file" # (Fn) Create a file and its parent directories if they do not exist: mf <file_path> (~/.functions.zshrc)
alias ft="find-text" # (Fn) Search for text in files and display matching lines with context: ft <search_text> <?directory> (~/.functions.zshrc)
alias fdr="find-directory" # (Fn) Find directories by name and display their last modified dates: fdr <directory_name> (~/.functions.zshrc)
alias v2f="video2frames" # (Fn) Convert a video file into a series of PNG images: v2f <video_path> (~/.functions.zshrc)
alias f2v="frames2video" # (Fn) Create a video file from a series of PNG images: f2v <output_video_filename> <frames_per_second> (~/.functions.zshrc)
alias cv="cut-video" # (Fn) Cut a segment from a video file using ffmpeg: cv <input_filename> <start_time> <duration> <output_filename> (~/.functions.zshrc)
alias gfps="get-fps" # (Fn) Calculate and round the average frame rate of a video file: gfps <video_file> (~/.functions.zshrc)
alias m3ud="m3u-download" # (Fn) Download a video stream from an .m3u8 playlist file using ffmpeg: m3ud <m3u8_url> <output_filename> (~/.functions.zshrc)
alias frepl="fn-replace" # (Fn) replace a part of a string with a new string: frepl <string> <substring> <new_substring> (~/.functions.zshrc)
alias cd="z" # (Fn) Use z of zoxide to navigate to directories more easily (~/.functions.zshrc)
alias sljd="jump-to-original-dir" # (Fn) Jump to original directory of a symbolic link (~/.functions.zshrc)
# alias cgc="copilot-generate-commit" # (Fn) Generate a git commit message using GitHub Copilot based on the staged changes (~/.functions.zshrc)
alias sc="strip_colors" # (Fn) Remove color codes from text (~/.functions.zshrc)
alias xc="extract_columns" # (Fn) Extract columns from piped input: xc <column_numbers> (~/.functions.zshrc)
alias aad="aria-download" # (Fn) Download a file using aria2c with optimized settings: aad <file_url> <output_filename> (~/.functions.zshrc)
alias lv="loop-video" # (Fn) Loop a video file indefinitely using ffmpeg: lv <input_video> <output_video> (~/.functions.zshrc)
alias ghg="ghget" # (Fn) Download a directory from a GitHub repository. Usage: ghg <github-url> [output-dir] (~/.functions.zshrc)
alias gdfc="git_diff_code" # (Fn) Open the diff of hash commit in VS Code: gdfc <commit_hash> (~/.functions.zshrc)
alias ha='help_alias' # (Fn) Search for specific aliases in all zshrc files: ha <alias_name> (~/.functions.zshrc)
alias ordd="open-redroid" # (Fn) opens redroid
alias oio="open-in-obsidian" # (Fn) opens obsidian with the current directory as vault


# Custom aliases
alias glom="git pull origin master" # Pull the latest changes from the master branch
alias glod="git pull origin develop" # Pull the latest changes from the develop branch
alias gs="git status" # Show the working tree status
alias gl="git pull" # Pull the latest changes from the current branch's remote
alias glo="git pull origin" # Pull changes from the specified remote (origin)
alias gcl="git clone" # Clone a repository into a new directory
alias gp="git push" # Push local changes to the remote repository
alias gc="git commit" # Record changes to the repository
alias gcm="git commit -m" # Commit with a message
alias gcmnv="git commit --no-verify -m" # Commit with a message
alias gb="git branch --sort=-committerdate" # List branches sorted by last commit date
alias gt="git checkout" # Switch branches or restore working tree files
alias gtb="git checkout -b" # Create a new branch and switch to it
alias ga="git add" # Add file contents to the index (staging area)
alias gm="git merge" # Join two or more development histories together
alias gwl="git worktree list" # List all worktrees associated with the repository
alias gwa="git worktree add" # Add a new worktree linked to the repository
alias gwd="git worktree remove" # Remove a worktree from the repository
alias gws="git worktree prune" # Prune worktrees that have been removed from
alias gfur="git fetch --all --prune --tags --prune-tags --progress" # Update list of remote branches
alias ggurl="git config --get remote.origin.url" # Get remote origin url of current git repo
alias gsurl="git remote set-url origin" # Set remote origin url of current git repo
alias gd="git diff" # Show changes between commits, commit and working tree, etc
alias gds="git diff --staged" # Show changes between staged changes and the last commit
alias gdc="git diff --cached" # Show changes between staged changes and the last
alias gigt="git_interactive_checkout" # Git interactive checkout
alias pys="python3 -m http.server 8000 --directory" # Start a simple HTTP server in a specified directory
alias pyv="python3 -m venv venv && source venv/bin/activate" # Create and activate a Python virtual environment
alias pyv3="virtualenv --python=python3.6 venv" # Create a virtual environment with Python 3.6
alias pyv4="virtualenv --python=python2.7 venv" # Create a virtual environment with Python 2.7
alias sv="source venv/bin/activate" # Activate the virtual environment
alias rv="rm -rf ./venv" # Remove the virtual environment directory
alias deac="deactivate" # Deactivate the current virtual environment
alias pir="pip install -r requirements.txt" # Install packages from requirements.txt
alias pfr="pip freeze > requirements.txt" # Generate requirements.txt file from pip freeze
alias py="python3" # Alias for Python 3 interpreter
alias py2="python" # Alias for Python interpreter (usually Python 2)
alias dps="docker ps" # List running Docker containers
alias dpi="docker images" # List Docker images on the system
alias dsa="docker ps -aq | xargs docker stop" # Stop all running containers
alias dra="docker ps -aq | xargs docker rm -f" # Force remove all containers
alias dco="docker compose" # Alias for docker compose
alias ys="yarn start" # Start the application using Yarn
alias yad="yarn add --dev" # Add a package as a development dependency using Yarn
alias ya="yarn add" # Add a package using Yarn
alias yb="yarn build" # Build the application using Yarn
alias yb_="yarn build:" # Build a specific target using Yarn build prefix
alias yd="yarn dev" # Run development server using Yarn
alias yd_="yarn dev:" # Run a specific development target with Yarn prefix
alias yi="yarn init" # Initialize a new Yarn project
alias yil="yarn install" # Install all dependencies defined in package.json using Yarn
alias yt="yarn test" # Run tests defined in package.json using Yarn
alias yrm="yarn remove" # Remove a package using Yarn
alias yr="yarn run" # Run an arbitrary command defined in package.json using Yarn
alias pnpi="pnpm install" # Install all dependencies defined in package.json using pnpm
alias fcw="fuzzy-code-workspaces && exit" # Open a workspace in Visual Studio Code using fzf to select from recent workspaces
alias co="code" # Open Visual Studio Code editor
alias cog="code -g" # Open Visual studio code with goto argument
alias cox="code . && exit" # Open current directory in VS Code and exit terminal
alias cco="code --disable-extensions --user-data-dir='/tmp/code-user-data-dir' --extensions-dir='/tmp/code-extensions-dir'" # Open VS Code without extensions
alias _co="sudo code --user-data-dir=~/.vscode-root --no-sandbox" # Open VS Code with root privileges
alias cof="fzf --bind 'enter:become(code {})'" # Use fzf to select and open files in VS Code
alias gob="go build" # Build Go project
alias gor="go run"  # Run Go project
alias gog="go get"  # Download and install packages
alias tm="tmux"    # Start a new tmux session
alias tms="tmux new-session -s" # Start a new tmux session with a specific name
alias tks="tmux kill-session -t" # Kill a specific tmux session
alias tma="tmux attach"    # Attach to the last tmux session
alias tmat="tmux attach -t" # Attach to a specific tmux session
alias tmls="tmux ls"       # List all tmux sessions
alias tmd="tmux detach"    # Detach from current tmux session
alias tmks="tmux kill-server" # Kill all tmux sessions
alias cpwd="pwd | xclip -selection clipboard" # Copy current working directory to clipboard
alias xpwd="kitty --working-directory=$(pwd) -e /bin/zsh &>/dev/null &;disown %1" # Open Terminator terminal in current directory
alias agdi="ag --path-to-ignore .dockerignore --files-with-matches" # Search for matches ignoring .dockerignore
alias aggi="ag --path-to-ignore .gitignore --files-with-matches" # Search for matches ignoring .gitignore
alias kubectl="minikube kubectl --" # Use minikube's kubectl command
alias dsize="sudo du -d 1 -h" # Display disk usage of current directory in human-readable format
alias chmdn="stat --format '%a'" # Show file permissions in numeric format
alias acs="apt-cache search" # Search for packages in APT
alias cf="copyfile" # Copy file command alias
alias cplc="fc -ln -1 | xsel --clipboard" # Copy last command to clipboard
alias pjson="pp_json" # Pretty print JSON data
alias vjson="is_json" # Validate if input is valid JSON
alias alg="alias | grep " # Search for specific aliases
alias q="exit 0" # Exit terminal session gracefully
alias ka="killall " # Kill all processes by name
alias open='xdg-open 2>/dev/null' # Open files or URLs with default application
alias rmv='sudo apt-get autoremove && sudo apt-get autoclean' # Clean up unused packages
alias prg='sudo dpkg --purge "dpkg --get-selections | grep deinstall | cut -f1"' # Purge uninstalled packages
alias crbg='gsettings get org.cinnamon.desktop.background picture-uri' # Get current desktop background URI
alias rcbg='replace $(curbg) "file\:\/\/" "" | xargs -I{} gio trash {}' # delete current background image
alias portainer='docker run --rm -d -p 9000:9000 --name portainer -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer; xdg-open http://localhost:9000' # Run Portainer Docker container and open it in browser
alias gps='sudo netstat -tulpn | grep -i' # Check which processes are listening on which ports
alias lps='sudo netstat -tulpn' # List all listening ports
alias pkgc='dpkg --list | wc --lines' # Count installed packages
alias ffont='fc-list | grep -i' # Find font location by name
alias lfont='fc-list' # List all installed fonts
alias sconky='~/.config/conky/MyMimosa/start.sh' # Start Conky configuration script
alias cswap='sudo swapoff -a; sudo swapon -a' # Turn off and then turn on swap space
alias memlim='ulimit -Sv' # Set memory limit for processes
alias fdd='fdfind -t d' # Find directories using fd command
alias fdf='fdfind -t f' # Find files using fd command
alias fd='fdfind' # Find files/directories using fd command
alias fnm='find . -name "node_modules" -prune -exec sh -c "echo -n \"{}\"; stat -c \" %y\" \"{}\"" \; | awk "{print \$2\" \"\$1}" | sort -k1' # Find node_modules directories and display their last modification time
alias wcpu='watch -n.1 "grep \"^[c]pu MHz\" /proc/cpuinfo"' # Monitor CPU frequency changes every second
alias lzsh='cat ~/.alias.zshrc | grep alias' # List all aliases defined in zshrc file
alias ximg='xclip -selection clipboard -t image/png -o >' # Copy image from clipboard to specified file
alias ctf='xclip -selection clipboard  -o >' # Copy content from clipboard to file
alias nfr='ffprobe -v error -select_streams v:0 -count_frames -show_entries stream=nb_frames -of default=noprint_wrappers=1:nokey=1' # Count number of frames in video file
alias echc='pactl load-module module-echo-cancel' # Load PulseAudio module for echo cancellation
alias mkdir='mkdir -p' # Create directory, including parent directories if necessary
alias ccat='ccat' # Syntax-highlighted cat command
alias sdtf='sudo touch /forcefsck' # Force file system check on next boot
alias chri="google-chrome --incognito" # Open chrome in incognito mode
alias ska=" showkey -a" # Show pressed characters in terminal. Press Ctrl+D to stop
alias rm="trash-or-rm" # (FN) Use trash to prevent permanent exclusion; paths in /tmp are removed permanently
alias rmrf="rm -rf" # Remove files and directories recursively
alias las="la -S" # List files by size
alias hsf="history | fzf" # Search history with fzf
alias psf="printenv | fzf" # Search printenv with fzf
alias pilb="pip-install-break" # Install Python packages using pip3 with system package break handling: pilb <package_names>
alias cwe="copy-with-exclusion" # Copies files from a source directory to a destination directory while excluding specified directories from the copy process: cwe <source_dir> <dest_dir> <exclude_dirs>
alias pc="print-colors" # Display a list of ANSI colors with their corresponding codes.
alias clgs="colorize-logs" # Colorize log messages based on a specified delimiter: clgs <delimiter>
alias blgs="bat --paging=never -l log" # Colorize log messages with bat
alias pxc="google-chrome -proxy-server=http://127.0.0.1:8888 --ignore-certificate-errors --disable-web-security --user-data-dir=~/proxy-chrome-data-dir" # Start Google Chrome with a proxy server and some insecure options
alias igc="google-chrome --ignore-certificate-errors --disable-web-security --user-data-dir=~/proxy-chrome-data-dir" # Start Google Chrome with some insecure options
alias zipe='git archive --format=zip -o output.zip HEAD ":(exclude).gitignore"' # Zip archive with git a exclude files at .gitignore
alias xwpp='echo "https://api.whatsapp.com/send?text=$(xclip -o -selection clipboard)" | xclip -selection clipboard' # Transform clipboard content link to WhatsApp message link
alias m="make" # Alias to make command
alias asdfls="asdf list" # List installed plugins. Optionally show git urls and git-ref
alias asdfla="asdf list all" # List plugins registered on asdf-plugins repository with URLs
alias asdfi="asdf install" # Install a specific version of a package
alias asdfl="asdf set" # Set the package local version
alias asdfg="asdf set --home" # Set the package global version
alias asdfre="asdf reshim" # Recreate shims for version of a package
alias asdfcur="asdf current" # List current versions
alias asdfpys="asdf set --home python system" # Set the Python system version in asdf to avoid conflicts
alias psmem="sudo ps_mem" # Display processes sorted by memory usage
alias _vi="sudo -E vim" # Open vi with root privileges
alias _vim="sudo -E vim" # Open vi with root privileges
alias rdbg="~/.local/bin/change_background &" # Change background every 60 seconds
alias bat="/usr/bin/bat" # Use bat instead of cat
alias wse="/usr/local/bin/wse" # Utility to enable or disable extensions
alias rss="open-rss" # Open current rss link showing at conky
alias gssh="ssh-keygen -t rsa -b 4096 -C " # Generate private and public keys in ssh. usage-> gssh "nome@email.com"
alias gcia="~/bin/generate-context-ia" # Script que gera um context de arquivos para usar em prompts de IA
alias gcvia="~/bin/generate-coverage-ia" # Script que gera um context de cobertura de testes para usar em prompts de IA
alias ws="~/.local/bin/ws" # List recent VS Code workspaces and folders
alias clh="~/.local/bin/curl_headers" # Fetch and display HTTP headers from a URL
alias pscpu="~/.local/bin/pscpu" # Display processes sorted by CPU usage
alias cmtai="~/.local/bin/commitai" # Generate a git commit message using AI based on the changes
alias cpw="~/.local/bin/create_python_wrapper" # Create a Python script wrapper with shebang and executable permissions
alias coll="~/bin/copilot_ollama" # Up a ollama server based on GitHub Copilot model
alias tskm="ASDF_NODEJS_VERSION=23.11.1 TASKMASTER_SKIP_AUTO_UPDATE=1 npx task-master-ai" # using correct node version for task-master
alias fdpkgl="dpkg --list | extract_columns 2 3 | fzf" # Search installed dpkg packages with fzf
alias smif="LANG=C inxi -Fxxxrzc0 --usb" # show some system info
alias fapf="ls /usr/share/applications | fzf | xargs -I{} echo \"/usr/share/aplications/{}\"" # find application desktop file with fzf
alias bclg="~/bin/build-changelog" # Generate a changelog from git commit history: buildchangelog
alias rtk='nocorrect rtk' # Run the rtk command without zsh auto-correction
alias clol="export ANTHROPIC_AUTH_TOKEN=ollama;export ANTHROPIC_BASE_URL=http://localhost:11434; claude  --model github-copilot:gpt-4.1"
alias clolh="export ANTHROPIC_AUTH_TOKEN=ollama;export ANTHROPIC_BASE_URL=http://localhost:11434; claude  --model github-copilot:claude-haiku-4.5"
alias cef="copy_env_files" # copy .env files from current directory to a specified destination directory: cef <destination_directory>
alias cpt="ASDF_NODEJS_VERSION=23.11.1 asdf exec copilot" # using correct node version for copilot
alias difft="/usr/local/bin/difft" # using difftastic to compare files
alias sg="$HOME/.local/share/pnpm/ast-grep" # using sg to run ast-grep
alias bpp="export HTTP_PROXY=http://0.0.0.0:8080 && export HTTPS_PROXY=http://0.0.0.0:8080" # add proxy variables for burp
alias npx="pnpm dlx" # use pnpm dlx instead of npx
alias r="exec $SHELL" # Restart the current shell session
alias ghal="gh auth login"
alias ghas="gh auth status"
alias ghasa="gh auth status --active"
alias gcrs="git-crypt status"
alias gcru="git-crypt unlock"
alias gcri="git-crypt init"
alias uvv="uv venv"
alias uvs="uv sync"
alias uvpsr="uv pip sync requirements.txt"
alias gmn="ASDF_NODEJS_VERSION=23.11.1 asdf exec gemini --model auto" # using correct node version for gemini
alias gmp="ASDF_NODEJS_VERSION=23.11.1 asdf exec gemini --model gemini-3-pro-preview" # using correct node version for gemini
alias gmp2="ASDF_NODEJS_VERSION=23.11.1 asdf exec gemini --model gemini-2.5-pro" # using correct node version for gemini
alias gmf="ASDF_NODEJS_VERSION=23.11.1 asdf exec gemini --model gemini-3-flash-preview" # using correct node version for gemini
alias dspf="sudo docker system prune -a --volumes --force"
alias rmcch='rm -rf */Cache */Code Cache */GPUCache */CacheStorage */DawnGraphiteCache */DawnWebGPUCache */AutofillAiModelCache \ShaderCache GrShaderCache GPUPersistentCache GraphiteDawnCache'

# Global aliases (expand anywhere in the command line). Usage: docker ps G nginx | curl -s api J
alias -g G='| grep -i' # Pipe output to case-insensitive grep
alias -g L='| less -R' # Pipe output to less, keeping colors
alias -g J='| jq .' # Pipe output to jq pretty print
alias -g C='| xclip -selection clipboard' # Pipe output to clipboard
alias -g NE='2>/dev/null' # Discard stderr

# Suffix aliases (open file by typing its name)
alias -s {json,yml,yaml,md,ts,go,html,css,txt,md}=code # Open these file types in VS Code
alias -s log='bat --paging=never -l log' # Show log files with bat

# gh
alias ghpr="gh pr create --fill" # Create a pull request using commit info
alias ghpv="gh pr view --web" # Open current pull request in browser
alias ghpc="gh pr checkout" # Check out a pull request locally
alias ghpl="gh pr list" # List pull requests
alias ghrw="gh run watch" # Watch a GitHub Actions run
alias ghrv="gh repo view --web" # Open repository in browser

# uv / pnpm
alias uvr="uv run" # Run a command in the uv environment
alias uva="uv add" # Add a dependency with uv
alias uvad="uv add --dev" # Add a development dependency with uv
alias uvt="uv run pytest" # Run tests with pytest through uv
alias pn="pnpm" # Alias for pnpm
alias pnr="pnpm run" # Run a package.json script with pnpm
alias pnd="pnpm dev" # Run development server with pnpm
alias pna="pnpm add" # Add a package with pnpm

# rg / kubectl
alias rgi="rg -i" # Case-insensitive ripgrep search
alias rgf="rg --files | rg" # Search file names with ripgrep: rgf <pattern>
alias k="kubectl" # Alias for kubectl (resolves to minikube kubectl alias)
alias kgp="kubectl get pods" # List Kubernetes pods
alias klf="kubectl logs -f" # Follow Kubernetes pod logs

# git / docker / system
alias gundo="git reset --soft HEAD~1" # Undo last commit, keep changes staged
alias glast="git log -1 --stat" # Show last commit with changed files
alias gbcp="git branch --show-current | xclip -selection clipboard" # Copy current branch name to clipboard
alias dlf="docker container logs -f" # Follow Docker container logs
alias dsh="docker-shell" # (Fn) Open a shell in a running container: dsh <container> [shell] (~/.functions.zshrc)
alias path='echo $PATH | tr ":" "\n"' # List PATH entries one per line
