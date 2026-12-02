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
