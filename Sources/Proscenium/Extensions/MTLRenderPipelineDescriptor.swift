//
//  MTLRenderPipelineDescriptor.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

import Metal

internal extension MTLRenderPipelineDescriptor {
    
    enum Function: String {
        
        case grid
        
        case model
        
        internal var id: String {
            
            rawValue
        }
        
        internal var fragment: String {
            
            rawValue + "Fragment"
        }
        
        internal var vertex: String {
            
            rawValue + "Vertex"
        }
        
        internal var vertexDescriptor: MTLVertexDescriptor? {
            
            guard self == .model else { return nil }
            
            let descriptor = MTLVertexDescriptor()
                
            descriptor.attributes[0].format = .float3
            descriptor.attributes[0].bufferIndex = 2
            descriptor.attributes[0].offset = 0
                
            descriptor.attributes[1].format = .float4
            descriptor.attributes[1].bufferIndex = 2
            descriptor.attributes[1].offset = MemoryLayout<Float>.stride * 4
                
            descriptor.layouts[2].stride = MemoryLayout<Vertex>.stride
            
            return descriptor
        }
    }
    
    convenience init(_ function: Function,
                     _ library: MTLLibrary) {
        
        self.init()
        
        fragmentFunction = library.makeFunction(name: function.fragment)
        vertexFunction = library.makeFunction(name: function.vertex)
        
        colorAttachments[0].pixelFormat = .bgra8Unorm
        
        depthAttachmentPixelFormat = .depth32Float
        
        vertexDescriptor = function.vertexDescriptor
    }
}
