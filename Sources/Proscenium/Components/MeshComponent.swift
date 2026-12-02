//
//  MeshComponent.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

public struct MeshComponent: Component {
    
    public var isHidden: Bool = false
    
    public var mesh: Mesh?
    
    public init(_ mesh: Mesh? = nil,
                _ isHidden: Bool = false) {
        
        self.mesh = mesh
        self.isHidden = isHidden
    }
}
