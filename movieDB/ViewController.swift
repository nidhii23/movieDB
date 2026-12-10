//
//  ViewController.swift
//  movieDB
//
//  Created by Nidhi Shah on 12/9/26.
//

import UIKit

struct Movie{
    let title: String
    let subtitle : String
    let imageName : String
    
}

class ViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    let movies: [Movie] = [
            Movie(title: "Star Wars Episode 1",
                  subtitle: "The Phantom Menace",
                  imageName: "starwars1"),

            Movie(title: "Star Wars Episode 2",
                  subtitle: "Attack of the Clones",
                  imageName: "starwars2"),

            Movie(title: "Star Wars Episode 3",
                  subtitle: "Revenge of the Sith",
                  imageName: "starwars3"),

            Movie(title: "Star Wars Episode 4",
                  subtitle: "A New Hope",
                  imageName: "starwars4"),

            Movie(title: "Star Wars Episode 5",
                  subtitle: "The Empire Strikes Back",
                  imageName: "starwars5"),

            Movie(title: "Star Wars Episode 6",
                  subtitle: "Return of the Jedi",
                  imageName: "starwars6"),

            Movie(title: "Star Wars Episode 7",
                  subtitle: "The Force Awakens",
                  imageName: "starwars7")
        ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 200
        
    }
    


}
extension ViewController : UITableViewDataSource {
    // Return the number of rows for the table.
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movies.count
    }

    // Provide a cell object for each row.
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       // Fetch a cell of the appropriate type.
       let cell = tableView.dequeueReusableCell(withIdentifier: "MovieTableViewCell", for: indexPath) as! movieTableViewCell
       
       // Configure the cell’s contents.
        let movie = movies[indexPath.row]

        cell.titleLabel.text = movie.title
        cell.subtitleLabel.text = movie.subtitle
        cell.movieImageView.image = UIImage(systemName: "pencil")
       return cell
    }
}
extension ViewController : UITableViewDelegate {
    
}
