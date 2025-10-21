//
//  MascotasRazaViewController.swift
//  Veterinaria
//
//  Created by MAC7 on 15/10/25.
//

import UIKit

class MascotasRazaViewController: UIViewController {

    @IBOutlet weak var tblMascotas: UITableView!
    var mascotas:[Mascota]!
    var raza = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "\(raza)s"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "DetallesMascota"{
            if let destino = segue.destination as? DetallesMascotaViewController, let indexPath = tblMascotas.indexPathForSelectedRow{
                
                destino.mascota = mascotas[indexPath.row]
            }
        }
    }

}

extension MascotasRazaViewController: UITableViewDataSource
{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return mascotas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableView.dequeueReusableCell(withIdentifier: "idCeldaMascota", for: indexPath) as? MascotasTableViewCell
        
        celda?.txtNombre.text = mascotas[indexPath.row].nombre
        celda?.txtServicio.text = "Visita para \((mascotas[indexPath.row].servicio ?? "Revision").lowercased())"
        celda?.imgMascota.image = mascotas[indexPath.row].image
        
        return celda!
    }
    
    
}
