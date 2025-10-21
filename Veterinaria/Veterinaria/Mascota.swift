//
//  Mascota.swift
//  Veterinaria
//
//  Created by MAC7 on 15/10/25.
//

import Foundation
import UIKit

class Mascota: NSObject{
    var nombre:String!
    var image:UIImage!
    var raza:String!
    var anios:Int!
    var genero:String!

    var duenio:String!
    var tel:String!

    var descripcion:String!
    var servicio:String!
    
    init(nombre: String!, image:UIImage, raza:String, anios:Int, duenio:String, tel:String, descripcion:String, servicio:String, genero:String) {
        self.nombre = nombre
        self.image = image
        self.raza = raza
        self.anios = anios
        self.genero = genero
        self.duenio = duenio
        self.tel = tel
        self.descripcion = descripcion
        self.servicio = servicio
    }

}

