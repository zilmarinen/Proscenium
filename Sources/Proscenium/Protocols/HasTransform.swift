//
//  HasTransform.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

import simd

public protocol HasTransform: Node {
    
    var transform: simd_float4x4 { get }
}
