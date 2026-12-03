//
//  HasMesh.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

public protocol HasMesh: HasTransform {
    
    var mesh: MeshComponent { get }
}

public extension HasMesh {
    
    var mesh: MeshComponent {
        
        get {
            
            guard let component = get(component: MeshComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            self.set(newValue)
        }
    }
}
