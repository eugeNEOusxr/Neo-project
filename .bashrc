# Neo-Node Quick Notes

- Activate venv:
  source venv/bin/activate

- Run Flask:
  python app.py

- Run with ngrok tunnel:
  ./run_dev.sh

- Git push:
  git add .
  git commit -m "msg"
  git push

- Ngrok setup:
  Download ngrok, chmod +x ngrok, ./ngrok authtoken <token>

- Troubleshooting:
  Check running Flask: ps aux | grep python
alias activate="source ~/neo_project/venv/bin/activate"
alias runflask="python ~/neo_project/app.py"
alias rundev="bash ~/neo_project/run_dev.sh"
