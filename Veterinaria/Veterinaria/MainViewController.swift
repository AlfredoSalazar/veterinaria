//
//  ViewController.swift
//  Veterinaria
//
//  Created by MAC7 on 15/10/25.
//

import UIKit

class MainViewController: UIViewController {
    
    @IBOutlet weak var tblEspecies: UITableView!
    
    var mascotas:[Mascota]!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        mascotas = CargarMascotas()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "PasarAMascotas"{
            if let destino = segue.destination as? MascotasRazaViewController, let indexPath = tblEspecies.indexPathForSelectedRow{
                let razas = ObtenerRazas(from: self.mascotas)
                let especieSelecionada = razas.razas[indexPath.row]
                
                let mascotasDeEspecie = FiltradoDeEspecie(self.mascotas, especie: especieSelecionada)
                
                destino.mascotas = mascotasDeEspecie
                destino.raza = especieSelecionada
            }
        }
    }

    
    func CargarMascotas() -> [Mascota] {
        var mascotas = [Mascota]()

        // 1
        var mascota = Mascota(
            nombre: "Bell",
            image: UIImage(imageLiteralResourceName: "bell"),
            raza: "Perro",
            anios: 2,
            duenio: "María López",
            tel: "614-234-8921",
            descripcion: "Perro pequeño de color café claro, raza chihuahua. Es muy cariñosa y siempre busca estar cerca de su dueña.",
            servicio: "Vacunas",
            genero: "F"
        )
        mascotas.append(mascota)

        // 2
        mascota = Mascota(
            nombre: "Donaly",
            image: UIImage(imageLiteralResourceName: "donaly"),
            raza: "Perro",
            anios: 4,
            duenio: "Alexis Rodelas",
            tel: "614-768-2205",
            descripcion: "Perro negro con panza y hocico blanco, de pelo un poco largo. Le encanta correr y jugar con pelotas.",
            servicio: "Baño y corte de pelo",
            genero: "F"
        )
        mascotas.append(mascota)

        // 3
        mascota = Mascota(
            nombre: "Many",
            image: UIImage(imageLiteralResourceName: "many"),
            raza: "Perro",
            anios: 1,
            duenio: "Fernanda Castillo",
            tel: "614-998-1211",
            descripcion: "Perro dálmata cachorro lleno de energía. Sociable con otros perros y curioso por naturaleza.",
            servicio: "Desparasitante",
            genero: "M"
        )
        mascotas.append(mascota)

        // 4
        mascota = Mascota(
            nombre: "Muñeco",
            image: UIImage(imageLiteralResourceName: "muneco"),
            raza: "Perro",
            anios: 3,
            duenio: "Luis Hernández",
            tel: "614-777-5023",
            descripcion: "Perro negro con panza blanca y pelo corto. Es tranquilo y muy obediente, ideal para niños.",
            servicio: "Operacion de pata",
            genero: "M"
        )
        mascotas.append(mascota)

        // 5
        mascota = Mascota(
            nombre: "Wilson",
            image: UIImage(imageLiteralResourceName: "wilson"),
            raza: "Perro",
            anios: 1,
            duenio: "Paola García",
            tel: "614-445-3310",
            descripcion: "Cachorro de color negro con panza, patas y hocico cafés. Juguetón y muy curioso, adora los paseos.",
            servicio: "Corte de pelo",
            genero: "M"
        )
        mascotas.append(mascota)

        // 6
        mascota = Mascota(
            nombre: "Cake",
            image: UIImage(imageLiteralResourceName: "cake"),
            raza: "Gato",
            anios: 3,
            duenio: "Eduardo Molina",
            tel: "614-213-7762",
            descripcion: "Gato esponjoso de color café muy tenue. Le gusta dormir largas horas y recibir caricias en la cabeza.",
            servicio: "Corte de uñas",
            genero: "F"
        )
        mascotas.append(mascota)

        // 7
        mascota = Mascota(
            nombre: "Oreo",
            image: UIImage(imageLiteralResourceName: "oreo"),
            raza: "Gato",
            anios: 2,
            duenio: "Lucía Torres",
            tel: "614-689-9011",
            descripcion: "Gato negro con patitas, panza y hocico blancos. Muy cariñoso y juguetón con los niños.",
            servicio: "Vacunas",
            genero: "M"
        )
        mascotas.append(mascota)

        // 8
        mascota = Mascota(
            nombre: "Pudín",
            image: UIImage(imageLiteralResourceName: "pudin"),
            raza: "Gato",
            anios: 4,
            duenio: "Andrea Pérez",
            tel: "614-882-4459",
            descripcion: "Gato blanco con orejas, cara, patas y cola cafés. Elegante y curioso, le gusta observar desde la ventana.",
            servicio: "Vacunas",
            genero: "F"
        )
        mascotas.append(mascota)

        // 9
        mascota = Mascota(
            nombre: "Bugs",
            image: UIImage(imageLiteralResourceName: "bugs"),
            raza: "Conejo",
            anios: 2,
            duenio: "Jorge Mendoza",
            tel: "614-540-3022",
            descripcion: "Conejo mitad blanco y mitad gris con manchas en la cara y orejas grises. Le encanta comer zanahorias.",
            servicio: "Corte de pelo",
            genero: "M"
        )
        mascotas.append(mascota)

        // 10
        mascota = Mascota(
            nombre: "Cajeta",
            image: UIImage(imageLiteralResourceName: "cajeta"),
            raza: "Conejo",
            anios: 1,
            duenio: "Valeria Soto",
            tel: "614-912-8744",
            descripcion: "Conejo mitad blanco y mitad café claro, muy tranquilo y cariñoso. Disfruta que lo acaricien detrás de las orejas.",
            servicio: "Baño",
            genero: "F"
        )
        mascotas.append(mascota)

        // 11
        mascota = Mascota(
            nombre: "Tulio",
            image: UIImage(imageLiteralResourceName: "tulio"),
            raza: "Conejo",
            anios: 1,
            duenio: "David Morales",
            tel: "614-332-1512",
            descripcion: "Conejo completamente blanco. Es curioso y le gusta explorar nuevos espacios.",
            servicio: "Baño",
            genero: "M"
        )
        mascotas.append(mascota)

        // 12
        mascota = Mascota(
            nombre: "Mily",
            image: UIImage(imageLiteralResourceName: "mily"),
            raza: "Nutria",
            anios: 2,
            duenio: "Camila Ortiz",
            tel: "614-774-2299",
            descripcion: "Nutria promedio, juguetona y sociable. Le encanta nadar y jugar con pequeñas piedras.",
            servicio: "Baño",
            genero: "F"
        )
        mascotas.append(mascota)

        // 13
        mascota = Mascota(
            nombre: "Pabo",
            image: UIImage(imageLiteralResourceName: "pabo"),
            raza: "Hámster",
            anios: 1,
            duenio: "Ricardo Chávez",
            tel: "614-611-0034",
            descripcion: "Hámster café con cuello y hocico blancos. Muy activo, le gusta correr en su rueda por las noches.",
            servicio: "Vacunas",
            genero: "M"
        )
        mascotas.append(mascota)

        // 14
        mascota = Mascota(
            nombre: "Sonic",
            image: UIImage(imageLiteralResourceName: "sonic"),
            raza: "Erizo",
            anios: 3,
            duenio: "Sofía Herrera",
            tel: "614-509-7718",
            descripcion: "Puercoespín pequeño promedio, curioso y veloz. Tiene un carácter tranquilo pero juguetón.",
            servicio: "Baño",
            genero: "M"
        )
        mascotas.append(mascota)

        return mascotas
    }

    func ObtenerRazas(from mascotas: [Mascota]) -> (total: Int, razas: [String]) {
        // Obtenemos todas las razas en minúsculas para evitar duplicados por mayúsculas/minúsculas
        let razas = mascotas.map { $0.raza.lowercased() }
        
        // Eliminamos duplicados usando un Set
        let razasUnicas = Array(Set(razas)).sorted()
        
        let razasCapitalizadas = razasUnicas.map { $0.capitalized }
        
        // Retornamos el total y la lista de razas
        return (total: razasUnicas.count, razas: razasCapitalizadas)
    }
    
    func FiltradoDeEspecie(_ mascotas:[Mascota], especie:String) -> [Mascota] {
        return mascotas.filter { $0.raza.lowercased() == especie.lowercased() }
    }

}

extension MainViewController: UITableViewDataSource
{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let razas = ObtenerRazas(from: self.mascotas)
        return razas.total
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableView.dequeueReusableCell(withIdentifier: "idCeldaRaza", for: indexPath) as! RazaTableViewCell
        let razas = ObtenerRazas(from: self.mascotas)
        
        celda.txtRaza.text = razas.razas[indexPath.row]
        
        switch razas.razas[indexPath.row]{
        case "Gato":
            celda.imgRaza.image = UIImage(imageLiteralResourceName: "Gato")
        case "Perro":
            celda.imgRaza.image = UIImage(imageLiteralResourceName: "Perro")
        case "Conejo":
            celda.imgRaza.image = UIImage(imageLiteralResourceName: "Conejo")
        case "Erizo":
            celda.imgRaza.image = UIImage(imageLiteralResourceName: "Erizo")
        case "Hámster":
            celda.imgRaza.image = UIImage(imageLiteralResourceName: "Hamster")
        case "Nutria":
            celda.imgRaza.image = UIImage(imageLiteralResourceName: "Nutria")
        default:
            break
        }
        
        return celda
    }
    
    
}
