//
//  HasTransform.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

import simd

public protocol HasTransform: Node {
    
    var transform: TransformComponent { get }
}

public extension HasTransform {
    
    var transform: TransformComponent {
        
        get {
            
            guard let component = get(component: TransformComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            self.set(newValue)
        }
    }
}
