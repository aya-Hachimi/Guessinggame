README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@printf -- "- **Date and time:** %s\n" "$$(date)" >> README.md
	@printf -- "- **Number of lines:** %s\n" "$$(wc -l < guessinggame.sh)" >> README.md