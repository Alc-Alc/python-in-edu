import os

bind = "unix:/var/run/cabotage/cabotage.sock"
workers = int(os.environ.get("WEB_CONCURRENCY", 2))
accesslog = "-"
# Its default path is under $HOME, and the nobody user has no home.
control_socket_disable = True
