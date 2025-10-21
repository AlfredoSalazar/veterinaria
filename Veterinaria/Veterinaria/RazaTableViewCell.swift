//
//  RazaTableViewCell.swift
//  Veterinaria
//
//  Created by MAC7 on 15/10/25.
//

import UIKit

class RazaTableViewCell: UITableViewCell {

    @IBOutlet weak var txtRaza: UILabel!
    @IBOutlet weak var imgRaza: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
