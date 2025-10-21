//
//  MascotasTableViewCell.swift
//  Veterinaria
//
//  Created by MAC7 on 16/10/25.
//

import UIKit

class MascotasTableViewCell: UITableViewCell {
    
    @IBOutlet weak var txtNombre: UILabel!
    @IBOutlet weak var txtServicio: UILabel!
    
    @IBOutlet weak var imgMascota: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
