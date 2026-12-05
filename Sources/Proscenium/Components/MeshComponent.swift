//
//  MeshComponent.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

import Metal

public struct MeshComponent: @MainActor Component {
    
    private enum CodingKeys: CodingKey {
        
        case isHidden
    }
    
    public static let componentID: String = "Mesh"
    
    internal var buffer: MTLBuffer?
    
    public var isHidden: Bool = false
    
    public var mesh: Mesh? {
        
        didSet {
            
            buffer = nil
        }
    }
    
    public init(_ mesh: Mesh? = nil,
                _ isHidden: Bool = false) {
        
        self.mesh = mesh
        self.isHidden = isHidden
    }
}
