import std;
import source_lexer from "..";

fn main() {
    let text = "// a\nlet 中文2 = \"x\\\"\";"; var t = source_lexer::Token { .. };
    assert(source_lexer::next_token(text, 0, t) && text[t.start..t.end] == "let");
    assert(source_lexer::next_token(text, t.end, t) && text[t.start..t.end] == "中文2");
    assert(!source_lexer::next_token(text, t.start + 1, t) && t.kind == 1);
    assert(source_lexer::next_token(text, t.end, t) && t.kind == 4 && source_lexer::next_token(text, t.end, t) && t.kind == 3);
    assert(source_lexer::next_token("\"😀\"", 0, t) && t.kind == 3 && !source_lexer::next_token("\x01", 0, t));
    print("E2E OK");
}
