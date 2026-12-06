# mimi is a nice cat
# github : https://github.com/MohssineX
# Copyright (C) 2026 Mohssine <https://github.com/MohssineX>
# SPDX-License-Identifier: GPL-3.0-only

# core.py

# Import libraries

from config import COLOR_GREEN, COLOR_RED, COLOR_YELLOW, COLOR_RESET
import config as cfg
import logo
from datetime import datetime
import input_handler
import player
import downloader
from logger import log_error

def run():
    running = True

    while running:
        print("\033c", end="")

        print(f"{COLOR_GREEN}{logo.logo}{COLOR_RESET}")

        if datetime.now().weekday() == 4: # Friday
            print(f"{COLOR_GREEN}Jumu'ah Mubarak! Don't forget Surah Al-Kahf{COLOR_RESET}")
            print("")

        print(f"{COLOR_YELLOW}Welcome to the {cfg.appName} app{COLOR_RESET}")
        print("")

        input(f"Press the Enter button to start using the {cfg.appName} : ")
        print("")

        option, reciter, url, Nsurahint = input_handler.get_user_input()

        while True:
            if option == "1":
                    try:
                        user_action = player.play_surah(url, Nsurahint)
                        break

                    except Exception:
                        log_error()
                        input(f"{COLOR_RED}Err201 : Streaming failed [Check your internet or Wi-Fi connection and try again]>>>{COLOR_RESET}")
                        print("")

            else:
                try:
                    user_action = downloader.download_surah(url, reciter, Nsurahint)
                    break

                except Exception:
                    log_error()
                    print("")
                    input(f"{COLOR_RED}Err202 : Download failed [Check your internet connection, available disk space, and folder write permissions]>>>{COLOR_RESET}")
                    print("")

        while True:
            user_action = user_action.strip().lower()
            if user_action == "q":
                print("")
                print(f"{COLOR_YELLOW}goodbye{COLOR_RESET}")
                running = False
                break

            elif user_action == "r":
                print("\033c" , end="")
                break

            else:
                print("")
                print(f"{COLOR_RED}Err105 : Invalid choice [Please enter 'r' to restart or 'q' to quit]{COLOR_RESET}")
                print("")
                user_action = input(f"{COLOR_GREEN}Type 'r' to restart or 'q' to quit : {COLOR_RESET}")
