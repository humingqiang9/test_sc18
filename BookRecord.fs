// F# record type to represent book information
type Book = {
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    Pages: int
}

// Example usage:
// let myBook = {
//     Title = "The F# Programming Language"
//     Author = "Microsoft Press"
//     ISBN = "978-1234567890"
//     PublicationYear = 2023
//     Genre = "Technical"
//     Price = 49.99m
//     Pages = 350
// }