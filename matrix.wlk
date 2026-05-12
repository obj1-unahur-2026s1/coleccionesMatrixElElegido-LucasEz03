object neo {
    var energia = 100
    method saltar(){
        energia = energia * 0.5
    }
    method vitalidad(){
        return energia * 0.1
    }
    method esElegido(){
        return true 
    }

    method subirANave(){
        nave.subirA(self)
    }
}


object morfeo {
    var vitalidad = 8
    var estaCansado = false
    method esElegido(){
        return false 
    }
    method saltar(){
        vitalidad = 0.max(vitalidad - 1)
        estaCansado = !estaCansado
    }
    method vitalidad(){
        return vitalidad
    }
    method subirANave(){
        nave.subirA(self)
    }
}


object trinity {
    method vitalidad(){
        return 0 
    }
    method esElegido(){
        return false
    }
    method saltar(){
        //no hace nada
    }

    method subirANave(){
        nave.subirA(self)
    }
}

object nave {
    const property pasajeros = [neo, morfeo, trinity]

    method cantPasajeros(){
        return pasajeros.size()
    }

    method estaEnLaNave(unPasajero){
        return pasajeros.contains(unPasajero)
    }

    method subirA(unPasajero){
        if(self.estaEnLaNave(unPasajero)){
            self.error("El pasajero ya esta en la nave")
        }
        pasajeros.add(unPasajero)
    }

    method bajarA(unPasajero){
        if(!self.estaEnLaNave(unPasajero)){
            self.error("El pasajero NO esta en la nave")
        }
        pasajeros.remove(unPasajero)
    }

    method elDeMayorVitalidad(){
        return pasajeros.max({c => c.vitalidad()})
    }
    method elDeMenorVitalidad(){
        return pasajeros.min({c => c.vitalidad()})
    }
    method estaElElegido(){
        return pasajeros.any({p => p.esElegido()})
    }

    method chocar(){
        pasajeros.forEach({p => p.saltar()})
        pasajeros.forEach({p=> self.bajarA(p)})
    }

    method losNoElegidos(){
        return pasajeros.filter({p=> !p.esElegido()})
    }

    method acelera(){
        self.losNoElegidos().forEach({p=> p.saltar()})
    }
    
    method estaEquilibrada(){
        self.elDeMayorVitalidad().vitalidad() <= self.elDeMenorVitalidad().vitalidad() * 2
    }
    method pasajerosValiosos(){
        return pasajeros.filter({p=> p.vitalidad() >= 5})
    }

    method algunoEstaAlHorno(){
        return pasajeros.any({p=> p.vitalidad() == 0})
    }

    method todosPuedenEnfrentarUnAgente(){
        return pasajeros.all({p=> p.vitalidad() > 2})
    }

    method vitalidadPromedio(){
        return pasajeros.average({p=> p.vitalidad()})
    }

    method cantVitalidadPar(){
        return pasajeros.count({p=> p.vitalidad().even()})
    }
    method simulacroDeCombate(){
        pasajeros.forEach({p=>p.saltar() p.saltar() p.saltar()})
    }
    method vitalidadDePasajeros(){
        return pasajeros.map({p=>p.vitalidad()})
    }
    method ordernarDeMenorVitalidadAMayor(){
        return pasajeros.sortBy({
            p1, p2 => p1.vitalidad() < p2.vitalidad()
            })
    }
    method pasajeroAlAzar(){
        return pasajeros.random()
    }

    method cantPasajerosQueSonElegidos(){
        return pasajeros.count({p=> p.esElegido()})
    }
}