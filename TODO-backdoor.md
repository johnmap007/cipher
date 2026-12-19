# TODO

- [] Ensure the target distros are supported by compiling within each respective container and exporting packages out to the host

## Features to implement
- [x] Credential exfiltration
    - [x] Implement client module. Ensure server info can be changed at any time
      - [x] Implement compile time value assignment for server host and port values and local file path for credentials
    - [x] Develop server component
    - [x] Local exfil: Current implementation is to save information to a file on disk
      - If unchanged, it might be a good idea to implement a rootkit component to hide this file
    - [x] Thread exfil functionality so that no errors or any lag interfere with the main execution flow

- [x] Force password authentication per connection regardless of what sshd_config says 
  - Dependent on specific auth method string rather than directly editing the config file (for stealth purposes)
- [ ] Log erasure (Delete all log entries detailing successful login attempts that use backdoor functionality)
- [x] Package manager rules to block deletion/reinstallation of this SSH server across most major linux flavors
- [ ] Exfil files transferred via scp/sftp to remote server
