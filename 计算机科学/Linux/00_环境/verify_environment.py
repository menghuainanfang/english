from pathlib import Path
import json, os, platform, socket, subprocess, threading

work = Path.home() / 'training-environment'
work.mkdir(exist_ok=True)
os.chdir(work)

def run(args):
    return subprocess.run(args, check=True, capture_output=True, text=True, timeout=30).stdout.strip()

source = r'''#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>
#include <string.h>
int main(void) {
    int fd[2];
    if (pipe(fd) < 0) return 1;
    pid_t pid = fork();
    if (pid < 0) return 2;
    if (pid == 0) {
        close(fd[0]);
        const char *message = "pipe-ok";
        if (write(fd[1], message, strlen(message)) != 7) _exit(3);
        close(fd[1]);
        _exit(0);
    }
    close(fd[1]);
    char buffer[32] = {0};
    ssize_t count = read(fd[0], buffer, sizeof(buffer) - 1);
    close(fd[0]);
    int status;
    if (waitpid(pid, &status, 0) < 0) return 4;
    if (count != 7 || strcmp(buffer, "pipe-ok") || !WIFEXITED(status) || WEXITSTATUS(status)) return 5;
    puts(buffer);
    return 0;
}
'''
Path('process_pipe.c').write_text(source)
run(['gcc', '-Wall', '-Wextra', '-Werror', '-g', 'process_pipe.c', '-o', 'process_pipe'])
assert run(['./process_pipe']) == 'pipe-ok'
debug = run(['gdb', '--batch', '-ex', 'break main', '-ex', 'run', './process_pipe'])
assert 'Breakpoint 1,' in debug
trace = subprocess.run(['strace', '-e', 'trace=process', './process_pipe'], check=True, capture_output=True, text=True, timeout=30)
assert 'wait4(' in trace.stderr
server = socket.socket()
server.bind(('127.0.0.1', 0))
server.listen(1)
port = server.getsockname()[1]
def serve():
    conn, _ = server.accept()
    with conn:
        data = conn.recv(32)
        conn.sendall(data.upper())
thread = threading.Thread(target=serve)
thread.start()
with socket.create_connection(('127.0.0.1', port), timeout=5) as client:
    client.sendall(b'network-ok')
    assert client.recv(32) == b'NETWORK-OK'
thread.join(timeout=5)
assert not thread.is_alive()
server.close()
run(['python3', '-m', 'venv', '.venv'])
assert run(['.venv/bin/python', '-c', 'import sys; print(sys.prefix != sys.base_prefix)']) == 'True'
report = {
    'user': run(['whoami']), 'kernel': platform.release(),
    'gcc': run(['gcc', '--version']).splitlines()[0],
    'python': run(['python3', '--version']), 'git': run(['git', '--version']),
    'checks': {'c_compile_run': 'PASS', 'fork_pipe_wait': 'PASS', 'gdb_breakpoint': 'PASS',
               'strace_process': 'PASS', 'tcp_loopback': 'PASS', 'python_venv': 'PASS'}
}
Path('validation-results.json').write_text(json.dumps(report, indent=2) + '\n')
print(json.dumps(report, indent=2))
