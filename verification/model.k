import std;
import container_exec from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for st in 0..3 {
        for act in 0..3 {
            for ci in 0..2 {
                for det_i in 0..2 {
                    var c = container_exec::ContainerRef { state: st, active_execs: act, max_execs: 2, next_id: 1 };
                    let cmd = if ci == 0 { "" } else { "sh" };
                    let det = det_i == 1;
                    let exp = st == 1 && ci == 1 && act < 2;
                    let r = container_exec::start_exec(c, cmd, det);
                    let post = if exp {
                        r.rc == 0 && r.session_id == 1 && r.stream_attached == !det && c.active_execs == act + 1
                    } else {
                        r.rc > 0 && c.active_execs == act
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
