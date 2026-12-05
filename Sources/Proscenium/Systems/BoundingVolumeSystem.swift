//
//  BoundingVolumeSystem.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

import Deltille
import Euclid

public struct BoundingVolumeSystem<T: Tile>: System {
    
    public func update(scene: Scene) {
        
        let nodes = scene.children(with: BoundingVolumeComponent<T>.self)
        
        for node in nodes {
            
            guard let component = node.get(component: BoundingVolumeComponent<T>.self) else {
                
                fatalError("Invalid Node Component for \(String(describing: Self.self))")
            }
            
            let position = position(component.tile,
                                    component.scale,
                                    node.lattice.lattice)
            
            node.transform.position = .init(position)
        }
    }
}

internal extension BoundingVolumeSystem {
    
    func position(_ tile: T,
                  _ scale: Scale,
                  _ lattice: Double) -> Vector {
        
        switch scale {
            
        case .tile:
            
            //tiles are in world space
            return tile.vertex.vector(lattice)
            
        case .chunk:
            
            //chunks are parented to the region
            let origin = tile.transpose(scale,
                                        .tile)
            
            let parent = tile.transpose(scale,
                                        .region)
            
            let offset = parent.transpose(.region,
                                          .tile)
            
            return origin.vertex.vector(lattice) - offset.vertex.vector(lattice)
            
        case .region:
                
            //regions are in world space
            let origin = tile.transpose(scale,
                                        .tile)
                
            return origin.vertex.vector(lattice)
        }
    }
}
