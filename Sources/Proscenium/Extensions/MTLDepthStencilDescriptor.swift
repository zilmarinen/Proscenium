//
//  MTLDepthStencilDescriptor.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

import Metal

internal extension MTLDepthStencilDescriptor {
    
    convenience init(depthCompare: MTLCompareFunction,
                     depthWrite: Bool) {
        
        self.init()
        
        self.depthCompareFunction = depthCompare
        self.isDepthWriteEnabled = depthWrite
    }
}
