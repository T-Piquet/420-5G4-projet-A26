use std::io::{self, Write};
use rand::RngExt;

fn main(){
    let mut rng = rand::rng();
    let number = rng.random_range(1..=10);
    println!("Devine un chiffre de 1 à 10");
    print!("Tape ton choix: ");
    io::stdout().flush().unwrap();
    let mut guess = String::new();
    io::stdin()
        .read_line(&mut guess)
        .expect("Echec");
    println!("Votre choix: {}",guess);
    println!("Chiffre aléatoire: {}", number);
    if guess.trim().parse::<u32>().unwrap() == number {
        println!("Bravo! Tu as trouve!");
    } else {
        println!("Perdu! Le nombre etait {}.", number);
    }
}