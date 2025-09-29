"""A Riddle Game"""

import random;
import from byllm.llm { Model }

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

def give_hint(guess: str, answer: str) -> str by llm(
    "The player guessed '{guess}' but the correct answer is '{answer}'. "
    "Give a playful hint that nudges them closer without revealing the answer."
);

walker RiddleGame {
    has riddle: str;
    has answer: str;

    can play with entry;
}

impl RiddleGame.play {
    print("Riddle: " + self.riddle);
    print("Your guess: ");
    let guess = input();

    if guess.lower() == self.answer.lower() {
        print("Correct! Well done.");
        disengage;
    } else {
        print("Incorrect! Hint: " + give_hint(guess, self.answer));
        self.play();   # recursive call
    }
}

with entry:__main__ {
    root spawn RiddleGame(
        "What has keys but can't open locks?", "keyboard"
    );
    root spawn RiddleGame(
        "What runs but never walks?", "water"
    );
    root spawn RiddleGame(
        "What has a face and two hands but no arms or legs?", "clock"
    );
}

    

