//
//  HasMesh.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

public protocol HasMesh: HasTransform {
    
    var mesh: MeshComponent { get }
}
