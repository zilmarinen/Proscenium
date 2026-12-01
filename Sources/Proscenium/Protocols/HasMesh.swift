//
//  HasMesh.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

public protocol HasMesh: HasBoundingVolume {
    
    var isHidden: Bool { get }
    
    var mesh: String { get }
}
