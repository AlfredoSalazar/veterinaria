//
//  DetallesMascotaViewController.swift
//  Veterinaria
//
//  Created by MAC7 on 16/10/25.
//

import UIKit

class DetallesMascotaViewController: UIViewController {
    
    var mascota:Mascota!
    
    @IBOutlet weak var imgMascota: UIImageView!
    @IBOutlet weak var imgGenero: UIImageView!
    @IBOutlet weak var txtNombre: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let gradient = CAGradientLayer()
        gradient.colors = [UIColor.black.withAlphaComponent(0.7).cgColor, UIColor.clear.cgColor]
        gradient.locations = [0.0,1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.endPoint = CGPoint(x: 1.0, y: 0.0)
        gradient.frame = imgMascota.bounds
        imgMascota.layer.addSublayer(gradient)
        
        txtNombre.text = mascota.nombre
        imgMascota.image = mascota.image
        
        if mascota.genero == "M"{
            imgGenero.image = UIImage(imageLiteralResourceName: "M")
        }else{
            imgGenero.image = UIImage(imageLiteralResourceName: "F")
        }
    }

}

extension DetallesMascotaViewController: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        var titulo = ""
        switch section{
        case 0:
            titulo = "Detalles de la Mascota"
        case 1:
            titulo = "Detalles del Dueño"
        case 2:
            titulo = "Informacion Clinica"
        default:
            break
        }
        return titulo
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        switch section{
        case 0:
            return 3
        case 1:
            return 2
        case 2:
            return 1
        default:
            return 0
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableView.dequeueReusableCell(withIdentifier: "idDetalles", for: indexPath) as? InfoTableViewCell
        
        switch indexPath.section{
        case 0:
            switch indexPath.row{
            case 0:
                celda?.txtKey.text = "Raza"
                celda?.txtValue.text = mascota.raza
            case 1:
                celda?.txtKey.text = "Edad"
                celda?.txtValue.text = "\(mascota.anios!) años"
            case 2:
                celda?.txtKey.text = "Descripcion"
                celda?.txtValue.text = mascota.descripcion
            default:
                break
            }
        case 1:
            switch indexPath.row{
            case 0:
                celda?.txtKey.text = "Dueño"
                celda?.txtValue.text = mascota.duenio
            case 1:
                celda?.txtKey.text = "Telefono"
                celda?.txtValue.text = mascota.tel
            default:
                break
            }
        case 2:
            switch indexPath.row{
            case 0:
                celda?.txtKey.text = "Servicio"
                celda?.txtValue.text = mascota.servicio
            default:
                break
            }
        default:
            break
        }
        
        return celda!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 && indexPath.row == 2{
            return 250
        }
        return 50
    }
}
