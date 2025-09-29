import std

with entry {
    openai_key = std.get_env("OPENAI_API_KEY")
    gemini_key = std.get_env("GEMINI_API_KEY")

    if openai_key == None {
        report "OPENAI_API_KEY not set"
    } else {
        report "OPENAI_API_KEY is defined"
    }

    if gemini_key == None {
        report "GEMINI_API_KEY not set"
    } else {
        report "GEMINI_API_KEY is defined"
    }
}
