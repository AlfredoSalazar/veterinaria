//
//  InfoTableViewCell.swift
//  Veterinaria
//
//  Created by MAC7 on 16/10/25.
//

import UIKit

class InfoTableViewCell: UITableViewCell {

    @IBOutlet weak var txtKey: UILabel!
    @IBOutlet weak var txtValue: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
