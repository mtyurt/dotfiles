# create a virtual environment if it doesn't exist, and activate it
venv () {
    if [ ! -d ".venv" ]; then
        echo 'Creating virtual environment...'
        python3 -m venv .venv
    fi
    source .venv/bin/activate
}
