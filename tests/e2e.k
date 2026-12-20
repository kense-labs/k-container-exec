import std;
import container_exec from "..";

fn main() {
    var c = container_exec::ContainerRef { state: 1, active_execs: 0, max_execs: 2, next_id: 10 };
    let s1 = container_exec::start_exec(c, "/bin/sh", false);
    assert(s1.ok && s1.session_id == 10 && s1.stream_attached && c.active_execs == 1);
    let s2 = container_exec::start_exec(c, "ls", true);
    assert(s2.ok && s2.session_id == 11 && !s2.stream_attached && c.active_execs == 2);

    let full = container_exec::start_exec(c, "id", false);
    assert(!full.ok && full.rc == 3);
    assert(container_exec::exec_diagnostic(full.rc) == "exec_session_limit_reached");
    print("E2E OK");
}
