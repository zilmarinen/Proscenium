//
//  HasBoundingVolume.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

import Deltille

public protocol HasBoundingVolume: Node {
    
    associatedtype T: Tile
    
    var boundingVolume: BoundingVolumeComponent<T> { get set }
}

public extension HasBoundingVolume {
    
    var boundingVolume: BoundingVolumeComponent<T> {
        
        get {
            
            guard let component = get(component: BoundingVolumeComponent<T>.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            self.set(newValue)
        }
    }
}
