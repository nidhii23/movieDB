//
//  movieTableViewCell.swift
//  movieDB
//
//  Created by Nidhi Shah on 12/9/26.
//

import UIKit

class movieTableViewCell: UITableViewCell {
  
 
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var movieImageView: UIImageView!
    @IBOutlet weak var subtitleLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func infoButton(_ sender: UIButton) {
    }
}
