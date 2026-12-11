fn main() {
    let mut b = itoa::Buffer::new();
    println!("remote-exec lab build {}", b.format(42));
}
