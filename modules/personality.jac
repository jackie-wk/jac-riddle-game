
import from byllm { Model }
glob llm = Model(model_name="gpt-4o");
API_KEY = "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
enum Personality {
    INTROVERT,
    EXTROVERT,
    AMBIVERT
}

def get_personality(name: str) -> Personality by llm();

with entry {
    name = "Albert Einstein";
    result = get_personality(name);
    print(f"{result} detected for {name}");
}