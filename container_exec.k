namespace container_exec;

import std;
import .internal.container_exec_core;

// state: 0=stopped, 1=running, 2=paused
struct ContainerRef {
    state:        i64 = 1,
    active_execs: i64 = 0,
    max_execs:    i64 = 4,
    next_id:      i64 = 1,
}

struct ExecSession {
    ok:              bool = false,
    rc:              i64  = 0,
    session_id:      i64  = 0,
    stream_attached: bool = false,
}

inline fn exec_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "container_not_running"; }
    if rc == 2 { return "empty_exec_command"; }
    if rc == 3 { return "exec_session_limit_reached"; }
    return "unknown_error";
}

inline fn start_exec(c: ContainerRef&, cmd: const u8[:], detach: bool) -> ExecSession {
    if !container_exec_core::is_running(c.state) {
        return ExecSession { ok: false, rc: 1, .. };
    }
    if cmd.len == 0 || c.max_execs <= 0 {
        return ExecSession { ok: false, rc: 2, .. };
    }
    if c.active_execs >= c.max_execs {
        return ExecSession { ok: false, rc: 3, .. };
    }
    let sid = c.next_id;
    c.next_id += 1;
    c.active_execs += 1;
    return ExecSession { ok: true, rc: 0, session_id: sid, stream_attached: !detach };
}
