# Host <=> macvlan container network communication test

# Requirements
- iproute2 (Typically pre-installed on most major distros)
- ncat

# Usage
1. Run `test.sh`
1.1 If any errors occur the .env file can be edited as it will not be overwritten once created
1.2 Ensure the ip addresses for the container/host fall under the same subnet and feel free to change any other variables as needed
2. Output from the container/host will be prefixed with `[Container/Host] - `
