//
//  ComponentRegister.swift
//  Proscenium
//
//  Created by Zack Brown on 03/12/2026.
//

import Deltille

@MainActor
internal struct ComponentRegister {
    
    private(set) static var types: [String : any Component.Type] = [
        
        BoundingVolumeComponent<Hexagon>.componentID : BoundingVolumeComponent<Hexagon>.self,
        BoundingVolumeComponent<Triangle>.componentID : BoundingVolumeComponent<Triangle>.self,
        MeshComponent.componentID : MeshComponent.self,
        SoilableComponent.componentID : SoilableComponent.self,
        TransformComponent.componentID : TransformComponent.self
    ]
}

internal extension ComponentRegister {

    static func register<T: Component>(component type: T.Type) {
        
        types[type.componentID] = type
    }
}
