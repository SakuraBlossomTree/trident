# lichess-bot connects Trident to Lichess, its image already has Python and the chess library
FROM lichessbotdevs/lichess-bot:2026.12.27.2

# lichess-bot only accepts an executable engine file
COPY --chmod=755 mainv2-tt.py /trident/mainv2-tt.py

# Fail the build if the engine can't make a move
RUN printf 'position startpos\ngo movetime 500\nquit\n' | python3 /trident/mainv2-tt.py | grep '^bestmove'

CMD ["python3", "lichess-bot.py", "--disable_auto_logging"]
