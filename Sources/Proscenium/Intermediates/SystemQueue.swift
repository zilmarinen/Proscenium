//
//  SystemQueue.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

import Deltille

@MainActor
internal class SystemQueue {
    
    internal private(set) var systems: [ObjectIdentifier: any System] = [
        
        ObjectIdentifier(BoundingVolumeSystem<Triangle>.self) : BoundingVolumeSystem<Triangle>()
    ]
}

internal extension SystemQueue {
    
    func get<T: System>(system _: T.Type) -> T? {
        
        let key = ObjectIdentifier(T.self)
        
        return systems[key] as? T
    }
    
    func remove<T: System>(system _: T.Type) {
        
        let key = ObjectIdentifier(T.self)
        
        systems.removeValue(forKey: key)
    }
    
    func set<T: System>(_ system: T) {
        
        let key = ObjectIdentifier(T.self)
        
        systems[key] = system
    }
}
