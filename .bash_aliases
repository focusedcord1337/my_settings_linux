#!/usr/bin/env bash

# Custom sys/bash commands
	alias ..='cd ..'
	alias lah='ls -lah'
	alias cl="clear"
	alias mkdir='mkdir -p'
	alias rm='rm -i'
	alias s.insta='sudo apt install'

# My mans
    export my_man="$HOME/my_linux/man"
	
    if [[ -x "/snap/bin/obsidian" ]] || snap list obsidian &> /dev/null; then
        export my_man_ed='obsidian'
        alias all_mans='$my_man'
    elif command -v code &> /dev/null; then 
        export my_man_ed='code'
    else
        export my_man_ed='nano'
    fi

    alias lnxs='$my_man_ed        "$my_man/usefull_comands.md" '
    alias gcmnd='$my_man_ed       "$my_man/git_commands.md"    '
    alias vs='$my_man_ed          "$my_man/vs_code.md"         '
    alias chawk='$my_man_ed       "$my_man/awk_cheat_sheet.md" '
    alias batman='$my_man_ed      "$my_man/batman.md"          '
    alias mcuxpresso='$my_man_ed  "$my_man/MCUXPresso.md"      '
    alias man_colors='$my_man_ed  "$my_man/man_colors.md"      '
    
# Battery commands 
    # List battery info
    alias batinfo='upower -i $(upower -e | grep BAT)'
    # See charge threshold 
    alias batlimit='cat /sys/class/power_supply/BAT1/charge_control_end_threshold | xargs -I {} echo {}"%"'
    # see status, limit and current now
    alias batall='head -n 1 /sys/class/power_supply/BAT1/{status,power_now,current_now,charge_control_end_threshold} 2>/dev/null'

# Env things
	alias os_version='lsb_release -a'
	alias os_v='lsb_release -a'
	alias penv='printenv | less'
	alias pzombie='ps -ef | grep defunct'

# MEMORY aliases
	alias df='df -h'
	# Get memory total of specified path
	alias memd='du -sh'

# Type aliases
	alias type="type -a"
	alias typ="type -a"

# Python
	alias py3='python3'
    # Enter a build in lib afterwards to see its man page
    alias lpy='pydoc3'
    alias lpip='python -m pip list'

# coloring less & manpages
	alias less='less --use-color'
	export MANPAGER="less --use-color"

# GIT aliases
	alias g='git'
    # Get root of git repo
    alias gr='git rev-parse --show-toplevel'
    # Git go to root of repo
    alias ggr='pushd $(git rev-parse --show-toplevel)'

	# See files in a commit E.g HEAD~1
	alias gnm='git diff-tree --name-only --pretty -r'
    # Names of files that have a diff
    alias gdnm='git diff --name-only'
    #Git diff excluding glob char mby make func
    alias gdf="git diff ':!/*lock'"
    
	alias gsts='git status'
	# glog with graph to visualize the branch entangelment 
	alias gl='git log --decorate --graph --oneline'
    alias gls='git log --decorate --graph --oneline && git status'
    alias glo='git log --oneline'
	alias glog='git log --oneline'

	# Git tags 
        # List local tags
		alias glt='git tag -n'
        # List remote tags
		alias grt='git ls-remote --tags origin'

	# Git commits
		alias ga='git add'
        # Commit file specify path to stage and commit it directly
		alias gco='git commit'
        # Commits all files in repo 
		alias gca='git add -A && git commit'
        # Commits all tracked files in repo
        alias gct='git commit -a'

		alias gcam='git commit --amend'

	# Git push & pulls
		# pulls repo 
		alias pu='git pull'
		alias ppu='git pull && git push'
		alias gpust='git push --tags'

	# Git branches
		alias gb='git branch -vv'
		alias gbc='git switch -c'
		alias grso='git remote show origin'

	# Git switch
		alias gsw='git switch'
		alias gswm='git switch main || git switch master'

		alias gswl='git switch -' 

		alias gbm='git switch main || git switch master && git pull'
		alias gmm='git switch main || git switch master && git pull && git switch - && git merge main || git merge master'

#run my own programs
    # Backupp all your settings
	alias svs='~/my_linux/backupp_all.sh'
	# Builds a c header and source file
    alias chs='~/qlf/c/gen_hdr_src/build_h_source.sh'
	# Builds a c++ header and source file
    alias cphs='~/qlf/cpp/gen_hdr_src/build_h_source.sh'
    # Compiles program & run program that shows your version of c++
    alias vcpp='my_cmpl ~/qlf/cpp/cpp_version.cpp && ~/qlf/cpp/cpp_version'
    # Generates a python moduel interactivly
	alias pygen='python3 ~/libs/py/gen_py.py'

# MCU Aliases
    # Platformio
    # Builds upploads and monitors prodjects to get sepcific env from .ini file add flag -e<env name> 
    alias pior='pio run -t upload -t monitor'
    # Run this if platformio wont auto launch it when upploading
    alias teensy_loader='~/.platformio/packages/tool-teensy/teensy'

# Functions    

# Colors
    export reset_color="\033[00m"
    # See my own man or E.g man console_codes man 5 terminfo man tput ... 
    colors(){ # Print all 256 colors or 1
        # ANSI Colors supported in terminal
        local n_colors="$(tput colors)"
        local i clr_code

        if [[ "$#" -gt "0" ]]; then
            for arg in "$@"; do
                # If arg is digits only and in supported range
                if [[ "$arg" =~ ^[0-9]+$ && "$arg" -le  "$n_colors" ]]; then
                    local raw_code="$(tput setaf "$arg")"
                    local printable_code="${raw_code//$'\e'/\\033}"
                    local ps1_code="\\[$printable_code\\]"
                    printf '%s[%d]:\tPortabel: %-16s\tPS1:\t%s\033[0m\n' "$raw_code" "$arg" "$printable_code"  "$ps1_code"
                fi         
            done
        else
            if [[ "$n_colors" =~ ^[0-9]+$ ]]; then
                for ((i = 0; i < n_colors; i++)); do
                    local raw_code="$(tput setaf "$i")"
                    local printable_code="${raw_code//$'\e'/\\033}"
                    local ps1_code="\\[$printable_code\\]"
                    printf '%s[%d]:\tPortabel: %-16s  PS1: %s\033[0m\n' "$raw_code" "$i" "$printable_code"  "$ps1_code"
                done
                printf '\e[0m'
            fi
        fi
    }

	my_sys_info(){ # print desired sys info
		printf "Date: "
		date +%F
		printf "Week: "
		date +%V
		printf '\n'
		# Sys info
		lsb_release -a
		uname -r
		printf '\n'
	}

	# print on startupp every terminal
	my_sys_info

	bk(){ # Going backwards 1 or moore steps, popd to get back to dir

		backing="../"

		if [[ "$(($# + 0))" -gt 0 ]]; then
			if [[ " $((0 + $1))" -gt 1 ]]; then
				i=1
				while [[ "$i" -lt "$1" ]]; do
					backing="../$backing" #echo $backing
					((i++))
				done
			fi
		fi
		
		pushd "$backing"
	}

	my_sep(){ #Prints seperator
			local sep="_" 
			local ldiv=""
			local width=$(tput cols) # or width=$(tput cols) to always adapt to screen width growing
			# OBS ternary opp just for intergers!
			# (( $(tput cols) < $stdwidth  ? ( width = $(tput cols) ) : (width = $stdwidth))) 
			
			if [[ "$#" -gt 0 && "${#1}" -eq 1 ]]; then
				sep="$1"
			fi
			
			while [ "${#ldiv}" -lt "$width" ];
			do
				ldiv+="$sep"
			done

			printf "%q\n" "$ldiv"
	}

	my_ascii(){ # Prints ASCII characters, special characters excluded E.g \n
		my_sep

		seq 32 126 | awk 'BEGIN{print "\n\tOCT\tHEX\tDEC\tCHAR\n\t---\t---\t---\t-"}; 
		{printf("\t%o\t%x\t%d\t%c\n"),$1,$1,$1,$1}; 
		END{printf "\t---\t---\t---\t-\n\tOCT\tHEX\tDEC\tCHAR\n\t---\t---\t---\t---\n"}'
		
		my_sep
	}

	unit(){ # Function that prints out unit or convert a number based in unit
		
		if [[ $# -eq 0 ]]; then
			printf "%s\n" \
				"Usage: unit <value> <prefix>" \
				"       unit <value><prefix>" \
				"" \
				"Examples:" \
				"  unit 500 milli    -> 0.5" \
				"  unit 500m         -> 0.5" \
				"  unit 500T         -> 500 000 000 000 000" \
				"  unit 4 Gi         -> 4 294 967 296" \
				"" \
				"=== SI Decimal Prefixes (Base 10) ===" \
				"Name       Symbol   Value (based on 1)" \
				"----------------------------------------" \
				"quetta     Q        1e+30" \
				"ronna      R        1e+27" \
				"yotta      Y        1e+24" \
				"zetta      Z        1e+21" \
				"exa        E        1 000 000 000 000 000 000" \
				"peta       P        1 000 000 000 000 000" \
				"tera       T        1 000 000 000 000" \
				"giga       G        1 000 000 000" \
				"mega       M        1 000 000" \
				"kilo       k        1 000" \
				"hecto      h        100" \
				"deca       da       10" \
				"deci       d        0.1" \
				"centi      c        0.01" \
				"milli      m        0.001" \
				"micro      u / µ    0.000001" \
				"nano       n        0.000000001" \
				"pico       p        0.000000000001" \
				"femto      f        0.000000000000001" \
				"atto       a        1e-18" \
				"zepto      z        1e-21" \
				"yocto      y        1e-24" \
				"ronto      r        1e-27" \
				"quecto     q        1e-30" \
				"" \
				"=== Binary Computing Prefixes (Base 2) ===" \
				"Name       Symbol   Value (based on 1)" \
				"----------------------------------------" \
				"quebi      Qi       1 267 650 600 228 229 401 496 703 205 376" \
				"robi       Ri       1 237 940 039 285 380 274 899 124 224" \
				"yobi       Yi       1 208 925 819 614 629 174 706 176" \
				"zebi       Zi       1 180 591 620 717 411 303 424" \
				"exbi       Ei       1 152 921 504 606 846 976" \
				"pebi       Pi       1 125 899 906 842 624" \
				"tebi       Ti       1 099 511 627 776" \
				"gibi       Gi       1 073 741 824" \
				"mebi       Mi       1 048 576" \
				"kibi       Ki       1 024"
			return 0
		fi

		local val=""
		local prefix=""

		# Support both "unit 500 m" and "unit 500m"
		if [[ $# -eq 1 && "$1" =~ ^([+-]?[0-9]*\.?[0-9]+([eE][+-]?[0-9]+)?)([a-zA-Zµ]+)$ ]]; then
			val="${BASH_REMATCH[1]}"
			prefix="${BASH_REMATCH[3]}"

		elif [[ $# -eq 2 ]]; then
			val="$1"
			prefix="$2"
		
		else
			echo "Error: Invalid arguments. Run 'unit' with no arguments for help." >&2
			return 1
		fi

		awk -v val="$val" -v p="$prefix" 'BEGIN {
			# SI Large prefixes
			map["da"] = 1e1;  map["deca"]   = 1e1;  map["deka"] = 1e1;
			map["h"]  = 1e2;  map["hecto"]  = 1e2;
			map["k"]  = 1e3;  map["kilo"]   = 1e3;
			map["M"]  = 1e6;  map["mega"]   = 1e6;
			map["G"]  = 1e9;  map["giga"]   = 1e9;
			map["T"]  = 1e12; map["tera"]   = 1e12;
			map["P"]  = 1e15; map["peta"]   = 1e15;
			map["E"]  = 1e18; map["exa"]    = 1e18;
			map["Z"]  = 1e21; map["zetta"]  = 1e21;
			map["Y"]  = 1e24; map["yotta"]  = 1e24;
			map["R"]  = 1e27; map["ronna"]  = 1e27;
			map["Q"]  = 1e30; map["quetta"] = 1e30;

			# SI Small prefixes
			map["d"]  = 1e-1;  map["deci"]   = 1e-1;
			map["c"]  = 1e-2;  map["centi"]  = 1e-2;
			map["m"]  = 1e-3;  map["milli"]  = 1e-3;
			map["u"]  = 1e-6;  map["µ"]      = 1e-6; map["micro"] = 1e-6;
			map["n"]  = 1e-9;  map["nano"]   = 1e-9;
			map["p"]  = 1e-12; map["pico"]   = 1e-12;
			map["f"]  = 1e-15; map["femto"]  = 1e-15;
			map["a"]  = 1e-18; map["atto"]   = 1e-18;
			map["z"]  = 1e-21; map["zepto"]  = 1e-21;
			map["y"]  = 1e-24; map["yocto"]  = 1e-24;
			map["r"]  = 1e-27; map["ronto"]  = 1e-27;
			map["q"]  = 1e-30; map["quecto"] = 1e-30;

			# Binary Computing prefixes (IEC)
			map["Ki"] = 1024^1; map["kibi"] = 1024^1;
			map["Mi"] = 1024^2; map["mebi"] = 1024^2;
			map["Gi"] = 1024^3; map["gibi"] = 1024^3;
			map["Ti"] = 1024^4; map["tebi"] = 1024^4;
			map["Pi"] = 1024^5; map["pebi"] = 1024^5;
			map["Ei"] = 1024^6; map["exbi"] = 1024^6;
			map["Zi"] = 1024^7; map["zebi"] = 1024^7;
			map["Yi"] = 1024^8; map["yobi"] = 1024^8;
			map["Ri"] = 1024^9; map["robi"] = 1024^9;
			map["Qi"] = 1024^10; map["quebi"] = 1024^10;

			if (!(p in map)) {
				print "Error: Unknown prefix \x27" p "\x27. Run \x27unit\x27 for valid prefixes." > "/dev/stderr"
				exit 1
			}

			res = val * map[p]
			abs_res = (res < 0) ? -res : res

			# Expand numbers >= 1000 fully with space separators; keep small decimals clean
			if (abs_res >= 1000 && abs_res < 1e35) {
				str = sprintf("%.15f", res)
				sub(/\.?0+$/, "", str)
			} else {
				str = sprintf("%.18g", res)
			}

			# Insert spaces every 3 digits in the integer part (if not scientific notation)
			if (str !~ /[eE]/) {
				split(str, parts, ".")
				int_part = parts[1]
				dec_part = (length(parts) > 1) ? "." parts[2] : ""

				sign = ""
				if (substr(int_part, 1, 1) == "-") {
					sign = "-"
					int_part = substr(int_part, 2)
				}

				formatted = ""
				len = length(int_part)
				for (i = 1; i <= len; i++) {
					formatted = formatted substr(int_part, i, 1)
					rem = len - i
					if (rem > 0 && rem % 3 == 0) {
						formatted = formatted " "
					}
				}
				str = sign formatted dec_part
			}

			print str
		}'
	}

	my_lsmem(){ # Get a list file contents size sorted
		[[ "$#" -lt "1" ]] && printf "Need to sen in a path as arg\n" && return
		du -sh $1 | sort -h
	}

	cmpl(){ # Compiling c or c++ file using gcc | g++ can take in includes aswell
		my_sep
		cmpler=""
		printf "Arg1 = main.CXX, Arg [...] is include paths\n\n"

		if [[ "$#" -gt 0 ]]; then
			bin="${1%.*}"
			
			if [[ "$bin" != "$1" ]]; then
				exstension=".${1##*.}"
			
				if [[ "$exstension" = ".c" ]]; then
					cmpler="gcc"
				elif [[ "$exstension" = ".cpp" ]]; then
					cmpler="g++"
				fi
				
				if [[ "${#cmpler}" -gt 0 ]]; then
						cmpl_flags="-Wall -Wextra -Wpedantic -Werror -g"
						h_exstension=".h"
						spath="./"
						objct=""
						inp=""
						in="2"
					declare -a o_files
					
					while [[ "$in" -le "$#" ]]; do

						if [[ "${!in:0:2}" != "$spath" ]]; then 
							tmp="${!in%*.}"
							echo "tmp % = $tmp"	
						else
							tmp="${!in##*.}"
							echo "tmp ## = $tmp"
						fi
						
						if [[ "$exstension" = ".$tmp" ]]; then
							objct+="${!in%.$tmp}.o "
							o_files+=("${!in}")

						elif [[ "$h_exstension" = ".$tmp" ]]; then
							inp+="-I ${!in%/*} "

						else 
							inp+="-I ${!in} "
						fi
						((in++))
					done

					for i in $o_files; do
						compile="$cmpler -c $i $cmpl_flags $inp -o ${i%.*}.o"
						printf "%s\nObject compiled: %s\n\n" "$compile" "${i%.*}.o"
						$compile
					done

					compile="$cmpler $1 $objct $cmpl_flags $inp -o $bin"
					printf "%s\n" "$compile"
					$compile
				fi
				else
				printf "%s\n" "Arg 1 need to have an exstension"
			fi
		else
			printf "%s\n" "Need to send in atleast 1 arg.\narg 1 = file, [...] include path or file"
		fi
		my_sep
	}

	my_cxx_asm_cmpl(){ # Comiles cxx files and put out asmbly code for it, if c++

		cmpler=""
		v_standard="17"

		if [[ "$#" -eq 0 ]]; then
			printf "Arg1 = main.CXX, Arg2 = cxx standard (optinal, the default is 17)\n"
			printf "OBS. If Arg1 = *.cpp file then it will also generate a demangeled file\n\n"
		else
			bin="${1%.*}"
			
			if [[ "$#" -gt 1 ]]; then
				v_standard="$2"
			fi
			
			if [[ "$bin" != "$1" ]]; then
				exstension=".${1##*.}"
			
				if [[ "$exstension" = ".c" ]]; then
					cmpler="gcc "
					v_standard="-std=c$v_standard"
				
				elif [[ "$exstension" = ".cpp" ]]; then
					cmpler="g++ "
					v_standard="-std=c++$v_standard"
                    post_fix_demangeled="_demangeled.s"
                fi
			fi

            echo "$cmpler $1 $v_standard -S -fverbose-asm -o $bin.s"
            $cmpler "$1" "$v_standard" -S -fverbose-asm -o "$bin.s" 
            
            if [[ "$exstension" = ".cpp" ]]; then
                echo "c++filt < $bin.s > $bin$post_fix_demangeled"
			    c++filt < "$bin.s" > "$bin$post_fix_demangeled"
            fi
		fi
	}

	# Find funcs functions
	my_f_find(){ # Finds a file recursivly 

		if [[ "$#" -lt 1 ]]; then
			printf "Need too send in [path | file] [...]\n\n"
			printf "OBS Using wildcards inside args [\"\$n\"] or no \"\"'s for list of [\$n's]\n"
		else
			spath="./"
			j=1
			pretty=0
			#Check for flags
			while [[ "$j" -le "$#" ]]; do
				# If --pretty option is found		
				[[ "${!j}" == "--pretty" ]] && my_sep && pretty=1 && break
				((j++))
			done
			j=1

			if [[ "$#" -gt 1 ]]; then

				if [[ "${1:0:2}" != "$spath" ]]; then 
					tmp="$spath$1"
				else
					tmp="$1"
				fi
				readarray -d '' is_path < <(find -type d -wholename "${tmp%/}" -print0)
				
				#Check if 1st arg is a path
				if [[ "${#is_path[@]}" -gt 0 ]]; then
					spath=$1
					j=2
					in="$j"
				fi
			fi

			while [[ "$j" -le "$#" ]] 
			do
				readarray -d '' files < <(find $spath -type f -iwholename "${!j}" -print0)

				if [ "${#files[@]}" -gt 0 ]; then
					# If --pretty option
					[[ "$pretty" -gt "0" ]] && printf "\nSearch [$j]: \"${!j}\"\n%s\n\n" "Count: ${#files[@]}"

					for f in "${files[@]}"; do
						printf "%q\n" "$f"
					done
					# If --pretty option
					[[ "$pretty" -gt "0" ]] && my_sep
				fi
				((j++))
			done
		fi
	}

	my_dir_find(){ #Finds dirs containg args recursivly

		if [[ "$#" -lt 1 ]]; then
			printf "Need too send in [path | dir] [...]\n\n"
			printf "OBS --pretty flag defined!\nUsing wildcards inside args [\"\$n\"] or no \"\"'s for list of [\$n's]\n"
		else
			spath="." #Default path
			pretty=0 #Bolean for --pretty option
			j=1
			in="$j"
			# Check for flags
			while [[ "$j" -le "$#" ]]; do
				# If --pretty option is found
				[[ "${!j}" == "--pretty" ]] && my_sep && pretty=1 && break
				((j++))
			done
			j=1	
				
			if [[ "$#" -gt 1 ]]; then
				tmp="$1"
				readarray -d '' is_path < <(find -type d -wholename "${tmp%/}" -print0)
				
				if [[ "${#is_path[@]}" -eq 1 ]]; then
					spath="$1"
				fi
			fi

			while [[ "$j" -le "$#" ]]; do
				readarray -d '' dirs < <(find $spath -type d -iwholename "${!in}" -print0)

				if [[ "${#dirs[@]}" -gt 0 ]]; then
					# If --pretty option
					[[ "$pretty" -gt "0" ]] && printf "\nSearch [$in]: \"${!in}\"\n%s\n\n" "Count: ${#dirs[@]}"

					for dir in "${dirs[@]}"; do
						printf "%q\n" "$dir"
					done
					# If --pretty option
					[[ "$pretty" -gt "0" ]] && my_sep
				fi

				((j++))
				in="$j"
			done
		fi
	}

	grep_aliases() { # Function to grep aliases and get their doc if any
		if [[ "$#" -eq 0 ]]; then
			printf "Need at least 1 arg to search for regex\n\n"
			return 1
		fi

		local pattern
		pattern=$(IFS='|'; echo "$*")

		awk -v pat="$pattern" '
		BEGIN {
			red   = "\033[1;31m"
			green = "\033[0;32m"
			cyan  = "\033[0;36m"
			reset = "\033[0m"
		}
		$0 ~ pat && !/^[[:space:]]*#/ && /^[[:space:]]+alias/ {
			
			if (prev ~ /^[[:space:]]*#/) {
				clean_prev = prev
				sub(/^[[:space:]]+/, "", clean_prev)
				print "\n" green NR-1 cyan "- " reset clean_prev
			}
			line = $0
			sub(/^[[:space:]]+/, "", line)
			gsub(pat, red "&" reset, line)
			print green NR cyan ": " reset line
		}
		{ prev = $0 }
		' ~/.bash_aliases
	}

	pre_pend(){ # Add's prefix to files
		if [[ "$#" -gt 1 ]]; then
			ls $1 | while read -r file; do mv -- "$1/$file" "$1/$2$file"; done
		else
			printf "%s\n" "\nArg1 [what files], Arg2 [What to pre pend]"
		fi

	}

	de_pre_pend(){ # Function to remove prefix
		if [[ "$#" -gt 1 ]]; then
			ls $1 | while read -r file; do mv -- "$1/$file" "$1/${file#$2}" 2>/dev/null; done
		else
			printf "%s\n" "\nArg1 [what files], Arg2 [What to de pre pend]"
		fi
	}

    fnm_clean(){ # Cleans fikle names from !#
        if [[ "$#" -eq "0" ]]; then
            printf "Need to send in atleast 1 arg: [what file to change]\nRemeber to \"glob\" is using regex pattern"
        else
            shopt -s extglob

            for f in "$@"; do

                local d="$(dirname -- "$f")"
                new="$(basename -- "$f")"
                
                new="${f//&/and}"
                new="${new//[^a-zA-Z0-9._-\/]/_}"
                new="${new//+(_)/_}"

                new="${new//_./.}"
                new="${new%_}"
                new="${new#_}"
                
                [ "$f" != "$new" ] && mv -n -- "$f" "$d/$new"
            done
        fi    
    }

# Regex files
	ls_regex(){ # Function that gives a dir with files containing $1 can customize depth in $2

		if [[ "$#" -lt "1" ]]; then
			printf "Need too send in atleast 1 arg in order [regex, feilds, ...]\n\n"
			printf "OBS --pretty flag defined to make clearer output only usabel as arg 3!\n"
		elif [[ "$#" -lt "2" ]]; then
			grep -rl "$1" | cut -d '/' -f1 | uniq |  xargs -I {} echo {}
		else

			j=1
			pretty=0
			# Check for flags
			while [[ "$j" -le "$#" ]]; do
				# If --pretty option is found
				[[ "${!j}" == "--pretty" ]] && my_sep && pretty=1 && break
				((j++))
			done

			# Error checking for $2
			[[ "$2" == "--pretty" ]] && printf "%s\n" "The --pretty flag cant be arg 2!" && my_sep && return 
			[[ "$2" -eq "0" ]] && printf "%s\n" "The field arg need to be a number > 0!" && my_sep && return 

			[[ "$pretty" -gt "0" ]] && printf "Found regex \"$1\" in:\n\n"

			grep -rl "$1" | cut -d '/' -f"$2" | uniq |  xargs -I {} echo {}

			[[ "$pretty" -gt "0" ]] && my_sep
		fi
	}

	mv_w_regx(){ # Function that moves dirs/files from . if having regex inside it E.g moving all prodjecta that has #include <Arduino.h> in it  

		if [[ "$#" -lt "2" ]]; then
			my_sep "="
			printf "Need too send in [regex, dest] Optinal is [field | -flags ]\n"
			printf "\nOBS if argcount == 2 only files will be moved if > 2 it depends on your field value\n"
			printf "\nOBS field default = 1 else if n found in <= arg3 will be largest number\n"
			printf "\nOBS -n flag defined for dry run (if args == 3 only files with regex else if args > 3 => dry run dirs/files)!\n"
			my_sep "="
		elif [[ "$#" -eq "2" ]];then
			grep -rl "$1" |  xargs -I {} mv {} -t "$2"
		else

			flg_dry_run="-n"
			field="1"
			is_dry=0
			j=3

			# Check for flags
			while [[ "$j" -le "$#" ]]; do
				
				if [[ "${!j}" -gt "0" ]]; then
					field="${!j}"
					
				elif [[ "${!j}" = "$flg_dry_run" ]]; then
					is_dry=1
				fi

				((j++))
			done
			
			# If dry run option is found
			if [[ "$is_dry" -gt "0" ]]; then
				printf "Would move:\n"

				if [[ "$#" -eq "3" ]]; then
					grep -rl "$1" | xargs -I {} echo {} && return
				else
					grep -rl "$1" | cut -d '/' -f"$field" | uniq |  xargs -I {} echo {} && return
				fi
			fi

			grep -rl "$1" | cut -d '/' -f"$field" | uniq |  xargs -I {} mv {} -t "$2"
					
		fi
	}

	rm_empty_tmps(){ # Rm empty files and shows word count of non empty once matching a pattern
		find ~/ -type f -name ".*.tmp" -exec sh -c 'for f; do [ ! -s "$f" ] && echo "0 $f (Deleted)" && rm -i "$f" || wc -w "$f"; done' _ {} +
	}

    rm_bins(){ # Rm binaries in specific dir sent in IF in usr space
        
        if [[ "$#" -gt "0" ]]; then

            for rm_path in "$@"; do  
                is_home="$(echo "$(cd "$rm_path" 2> /dev/null && pwd)" | grep "$HOME/")"

                if [[ "${#is_home}" -gt 0 ]]; then
                    ls -dF "$rm_path"/* 2> /dev/null | grep '\*$' | xargs -I  {} -p bash -c 'rm ${1%\*}' _ "{}"
                else
                    printf "\nUnvalid path: %s\n\n" "$rm_path   =>\nPaths gotta be atleast $HOME/* and exist to work!\n"
                fi
            done
        else 
            printf "Gotta send in at least 1 arg!\n Args shall be paths in which to rm binary files in that location!\n" 
            printf "\nPaths gotta be atleast $HOME/* and exist to work!\n"
        fi
    }

    pdfs(){ # Can turn pdfs to text
        if [[ "$#" -eq "0" ]]; then
            my_sep "="; printf "Send in paths or .pdf names or regex for pdf matches as args\nDefault path/dir is ./ and files are *.pdf\n"; my_sep "="
        fi

        declare -r is_flagged="y"
        declare -a pdf_paths=() pdf_names=() 
        declare -A flags_hm=( # Init with sepcial flags
                ["-flags"]="-flgs" 
                ["--name-only"]="-nm" 
                ["--tst"]="echo 'hello world'" 
                ["--search="]="-s="
                ["--verbose"]="-v")
                # ["-ignore"]="-i")

        local keep_on='y'
        local grep_pdf=''

        for arg in "$@"; do

            # Show all flags and exit
            if [[ "$arg" == "-flags" || "$arg" == "${flags_hm[-flags]}" ]]; then 
                my_sep "=" 
                printf "Special FLAGS :\n\n"                    
                for key in "${!flags_hm[@]}"; do
                    echo "$key => ${flags_hm[$key]}"
                done; my_sep "="; return 0;

            # If key in -A arr 
            elif [[ -v flags_hm["$arg"] ]]; then 
                flags_hm["$arg"]="y"

            # If search flag found then add search word 
            elif [[ -v flags_hm["${arg%"${arg#"--search="}"}"] ]]; then
                grep_pdf+="${arg#"--search="}|"

            elif [[ "${arg:0:1}" == "-" ]]; then # If flag in -A arr element  

                # If search flag found then add search word 
                if [[ "${arg%"${arg#"${flags_hm["--search="]}"}"}" == "${flags_hm["--search="]}" ]]; then 
                    grep_pdf+="${arg#"${flags_hm["--search="]}"}|"
                
                else  # Toggel mode for flag
                    for key in "${!flags_hm[@]}"; do
                        [[ "$arg" == "${flags_hm["$key"]}" ]] && flags_hm["$key"]="y" && break
                    done
                fi 

            else # Add to array for path or file
                [[ -d "$arg" ]] && pdf_paths+=("$arg") && continue
                [[ "${arg: -4}" == ".pdf" ]] && pdf_names+=("$arg") || pdf_names+=("$arg".pdf) 
            fi
        done

        [[ "${#grep_pdf}" -gt "0" ]] && [[ "${grep_pdf: -1}" == '|' ]] && grep_pdf="${grep_pdf:: -1}"
        
        # If no paths or names found make defualt
        [[ "${#pdf_paths}" -eq "0" ]] && pdf_paths+=("./")
        [[ "${#pdf_names}" -eq "0" ]] && pdf_names+=("*.pdf")

        local f_pdf page_count pdf_content

        for nm in "${pdf_names[@]}"; do
            readarray -d '' find_hits < <(find "${pdf_paths[@]}" -type f -iname "$nm" -print0)
            
            for (( i=0; i < ${#find_hits[@]}; i++ )); do
                
                pdf_content="$(pdftotext "${find_hits[i]}" -)"
                page_count="$(  printf "%s" "$pdf_content" | awk -v p=0 '
                                { while (sub(/\x0c/, "")) p++ }
                                END { print (p > 0 ? p : 1) } 
                                '
                            )"
                
                # Header with info about pdf
                f_pdf="$(   printf "\033[48;5;16m\033[38;5;208m === %s ===\033[0K\033[00m \n" "${find_hits[i]}";
                            printf "\033[48;5;16m\033[38;5;87m (Pages. %s)\033[00m" "$page_count";
                            printf "\033[48;5;16m \033[38;5;221m (Lines. %s)\033[00m" "$(printf "%s\n" "$pdf_content" | wc -l)";
                            printf "\033[48;5;16m \033[91m (Chars. %s)\033[00m" "$(printf "%s\n" "$pdf_content" | wc -m)"; 
                            # Print backgounrd color until end of line
                            printf "\033[48;5;16m \033[0K\033[00m"
                        )";

                if [[ "${flags_hm["--name-only"]}" != "y" ]]; then
                    
                    f_pdf+="$( printf "%s" "$pdf_content" | 
                                awk -v end="$page_count" \
                                    -v verbose="${flags_hm["--verbose"]}" \
                                    -v f_nm="${find_hits[i]}" \
                                    -v pat="$grep_pdf" '   
                                    BEGIN {
                                        p=1
                                        background  =  "\033[48;5;16m"
                                        blue        =  "\033[38;5;33m"
                                        white       =  "\033[38;5;231m"
                                        purpel      =  "\033[38;5;165m"
                                        yellow      =  "\033[38;5;221m"
                                        red         =  "\033[1;31m"
                                        reset       =  "\033[00m"
                                        my_eol      =  "\033[0K"
                    
                                        printf "%s\n\n\t%s=== Page %d ===\n%s", background, blue, p, reset    
                                    }
                                    {
                                        while (sub(/\x0c/, "")) {
                                            p++
                                            if (p <= end) printf "%s\n\n\t%s=== Page %d ===\n\n%s", background, blue, p, reset
                                        }
                                        
                                        if ($0 != "") {
                                            line=$0

                                            if (verbose == "y") {
                                                printf "%s%s%s : %s%d : %s%s", background, purpel, f_nm, yellow, NR, my_eol, reset
                                            }
                                            
                                            if (pat != "") {
                                                gsub(pat, background red "&" reset background white, line)
                                            } 
                                            
                                            printf "%s%s%s%s\n%s", background, white, line, my_eol, reset
                                        }
                                    }
                                    END { print }' 
                            )"
                fi
                printf "%s" "$f_pdf"

                # printf "%s" "$f_pdf"
                # Need to expand 'str' can combo with vars using $'\n\n'"${a_color}"$'\033[00m'
                read -rp $'\n\n\033[92mPress any key: \033[00m' -sn1 tmp

            done
        done 
        echo 
    }

# Git branch funcs
    gd(){ # Git diff args => for ignoing
        declare -a gdiffs=()
        declare -a the_branches=()
        declare -A flags_hm=( # Init with sepcial flags
                           ["-flags"]="-flgs" 
                           ["-nm"]="--name-only"
                           ["-ignore"]="-i"
                           ["-verbose"]="-v")

        mapfile -t git_branches < <(git for-each-ref --format='%(refname:short)' refs/heads/ refs/remotes/)
        local toggel_ignore="n"
        local verbose_gd="n"

        if [[ "$#" -gt "0" ]]; then
            for arg in "$@"; do
                # Show all flags and exit
                if [[ "$arg" == "-flags" || "$arg" == "${flags_hm[-flags]}" ]]; then 
                    my_sep
                    printf "Special FLAGS (Also git diff flags work):\n\n"
                    for key in "${!flags_hm[@]}"; do
                        echo "$key => ${flags_hm[$key]}"
                    done
                    my_sep; return 0;
                fi

                [[ "$arg" == "-verbose" || "$arg" = "${flags_hm[-verbose]}" ]] &&  verbose_gd="y"

                if [[ "$toggel_ignore" == "n" && "$arg" == "-ignore" || "$arg" == "${flags_hm[-ignore]}" ]]; then
                    toggel_ignore="y"

                # Add a "special flag"
                elif [[ -v flags_hm["$arg"] && "$arg" != "flags_hm["-flags"]" ]]; then
                    gdiffs+=("${flags_hm[$arg]}")
                
                # Add a regular git diff flag
                elif [[ "${arg:0:1}" == "-" ]]; then
                    gdiffs+=("$arg")
                fi
            done

            set +H
            set +f

            local is_branch
            for arg in "$@"; do
                if [[ ! "${arg:0:1}" == "-" ]]; then
                    is_branch="0"
                    for gbranch in "${git_branches[@]}"; do
                        if [[ "$arg" == "$gbranch" ]]; then
                            [[ "$verbose_gd" == "y" ]] && echo "Branch match: $arg == $gbranch";

                            the_branches+=("$arg"); is_branch="1"; break;
                        fi
                    done
                    
                    [[ "$is_branch" == "1" ]] && continue

                    if [[ "$toggel_ignore" == "y"  ]]; then
                        [[ "$verbose_gd" == "y" ]] && echo "ignore $arg"
                        gdiffs+=(":!/*$arg")
                    else
                        gdiffs+=("$arg")
                    fi
                fi
            done
            set -H
            set -f
        else
            printf "Send -flgs to get flags!\nOBS using -i flag arguments become ignored from root of repo, Adding * at the end will make *ignored*\n\n"
            gdiffs+=("$(git rev-parse --show-toplevel)")
        fi

        [[ "$verbose_gd" == "y" ]] && echo "Command (REMEBER to '' ignores if using in terminal):"
        [[ "$verbose_gd" == "y" ]] && printf "git diff" && printf " %s" "${the_branches[@]}" "${gdiffs[@]}" && printf "\n\n"

        git diff "${the_branches[@]}" "${gdiffs[@]}"
    }

	gsync_remote_branches(){ # Removes all branches that has been deleted on remote
		branches="git branch -d"

		if [[ "$#" -gt "0" ]]; then
			flg_dry_run="-n"

			j=0
			# Check for flags
			while [[ "$j" -le "$#" ]]; do
				# If dry run option is found
				if [[ "${!j}" = "$flg_dry_run" ]]; then
					branches="printf "%s\n""
					break
				fi
				((j++))
			done
		fi

		git fetch --prune && git branch -vv | grep ': gone]' | awk '{print $1}' | xargs -r $branches
	}

	my_parse_git_branch() { # Function that only generate branch name if inside Git-repo
		if git rev-parse --is-inside-work-tree &>/dev/null; then
		echo " ($(git branch --show-current 2>/dev/null))"
		fi
	}

# Meta functions
    lsfuncs(){
        local fg_clr="\033[38;5;147m"
        local bg_clr="\033[48;5;232m"
        local reset_clr="\033[0m"
        local width=$(tput cols)

        if [[ "$#" -gt "0" ]]; then
            count=0
            declare -a func_matches
            for arg in "$@"; do
                    tmp="$(declare -F | grep -vE "^declare -f (_)" | awk '{print $3}' | grep "$arg")"
                    
                    if [[ "${#tmp}" -gt "0" ]]; then 
                        ((count++))
                    fi
                    func_matches+=($tmp)
            done
            # End func if matches found else print all user defined funcs
            if [[ "$count" -gt 0 ]]; then
                printf "$bg_clr$fg_clr%-${width}s$reset_clr\n" "${func_matches[@]}" | sort -u
                return 0;
            fi
        fi
        # Pipe all funcs into awk and print all the non _* funcs in colors above
        declare -F | awk -v bg=$bg_clr -v fg=$fg_clr -v rclr=$reset_clr -v WIDTH=$width '$3 !~ /^_/ { printf "%s%s%-*s%s", bg, fg,WIDTH, $3, rclr}' 
    }

    where_func(){ # See where function is defined
        
        if [[ "$#" -gt "0" ]]; then
            for arg in "$@"; do
                grep -rnE "^\s*(function\s+)?$arg(\s*\(\))?" ~/.bash_aliases ~/.bashrc ~/.bash_profile ~/.profile ~/.bashrc.d ~/.config/bash ~/scripts 2>/dev/null
            done
        fi
    }

# Completions
    init_git_completions(){ # Sets git completions for aliases
        
        if [[ -f /usr/share/bash-completion/completions/git ]]; then
            source /usr/share/bash-completion/completions/git

            __git_complete g __git_main

            declare -a git_comletions_switch=( [0]="gsw" [1]="gbc" )
            declare -a git_comletions_branch=( [0]="gb" [1]="grso" )
            declare -a git_comletions_status=( [0]="gsts" [1]="gls" )
            declare -a git_comletions_commit=( [0]="gco" [1]="gca" [2]="gct" [3]="gcam" )
            declare -a git_comletions_diff=( [0]=" gnm" [1]="gdnm" [2]="gdf" [3]="gd" )
            declare -a git_comletions_push=( [0]="ppu" [1]="gpust" )
            declare -a git_comletions_pull=( [0]="pu" [1]="gbm" )
            declare -a git_comletions_log=( [0]="gl" [1]="glo" [2]="glog" )
            declare -a git_comletions_add=( [0]="ga" )
            
            declare -A g_completions=(
                    ["switch"]="git_comletions_switch"
                    ["branch"]="git_comletions_branch"
                    ["status"]="git_comletions_status"
                    ["commit"]="git_comletions_commit"
                    ["diff"]="git_comletions_diff"
                    ["push"]="git_comletions_push"
                    ["pull"]="git_comletions_pull"
                    ["log"]="git_comletions_log"
                    ["add"]="git_comletions_add"
                )

            for key in "${!g_completions[@]}"; do
                declare -n nested_arr="${g_completions[$key]}"

                for alias in "${nested_arr[@]}"; do
                    __git_complete "${alias}" _git_"${key}"
                done
            done
        else 
            local red_text="\033[91m"
            printf "\n${red_text}Error %s ${reset_color}\n" 'Cant find git completions file!'
        fi
    }

init_git_completions

# Uppdate PS1 to include git branch if inside repo
	export PS1="${PS1%\\\$*}\[\033[38;5;14m\]\$(my_parse_git_branch)\[$reset_color\]\$ "