//
//  IsSoilable.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

import simd

public protocol IsSoilable: Node {
    
    var soilable: SoilableComponent { get }
}

public extension IsSoilable {
    
    var soilable: SoilableComponent {
        
        get {
            
            guard let component = get(component: SoilableComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            self.set(newValue)
        }
    }
}
