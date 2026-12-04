# mimi is a nice cat
# github : https://github.com/MohssineX
# Copyright (C) 2026 Mohssine <https://github.com/MohssineX>
# SPDX-License-Identifier: GPL-3.0-only

# main.py

def main():
    # import basic libraries
    import sys
    import os
    import signal

    if sys.platform == "win32": # Enable ANSI escape codes on Windows (not needed on Linux/Mac)
        os.system("")

    # Exit the application when pressing Ctrl+C.

    def handle_interrupt(sig, frame):
        print("\n")
        print("\033[33mThank you for using TilawaPlayer!\033[0m")
        sys.exit()

    signal.signal(signal.SIGINT, handle_interrupt)

    try:
        import core
        core.run()

    except Exception as err :
        print("\033c", end="")
        print("")
        print("\033[31mPANIC! : TilawaPlayer hit an unexpected error X(\033[0m")
        print("="*50)
        print("")
        print(f"What happened : {err}")
        print("")
        input("Please press enter to exit :")
        sys.exit()

if __name__ == "__main__":
    main()
