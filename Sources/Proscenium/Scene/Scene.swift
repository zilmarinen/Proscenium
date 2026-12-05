//
//  Scene.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Euclid
import Metal

open class Scene: Node {
    
    public internal(set) var camera = Camera()
    
    private var systems = SystemQueue()
}

public extension Scene {
    
    // MARK: Systems
    
    func get<T: System>(system type: T.Type) -> T? {
        
        systems.get(system: type)
    }
    
    func remove<T: System>(system type: T.Type) {
        
        systems.remove(system: type)
    }
    
    func set<T: System>(_ system: T) {
        
        systems.set(system)
    }
}

internal extension Scene {
    
    func update() {
        
        for (_, system) in systems.systems {
            
            system.update(scene: self)
        }
    }
}
