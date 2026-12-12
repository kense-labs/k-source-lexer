import std;
import source_lexer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { let s: u8[1] = [i as u8]; var t = source_lexer::Token { 9, 8, 7 }; let ok = source_lexer::next_token(s, 0, t);
        law(i, i >= 33 && i <= 126 && i != 34, ok, if ok { t.start == 0 && t.end == 1 } else { t.kind == 9 && t.end == 7 }); }
}
