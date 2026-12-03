//
//  Proscenium.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import AppKit
import Deltille
import Euclid
import Metal
import MetalKit

@MainActor
public class Proscenium: MTKView, MTKViewDelegate {
    
    public let scene = Scene()
    
    private let library: MTLLibrary
    private let queue: MTLCommandQueue
    
    public init(device: MTLDevice,
                library: MTLLibrary,
                queue: MTLCommandQueue) {
        
        self.library = library
        self.queue = queue
        
        super.init(frame: .zero,
                   device: device)
        
        delegate = self
    }
    
    @available(*, unavailable)
    public required init(coder _: NSCoder) {
        
        fatalError("init(coder:) has not been implemented")
    }
}

public extension Proscenium {
    
    func becomeDirty() {
        
        guard enableSetNeedsDisplay,
              !needsDisplay else { return }
        
        setNeedsDisplay(bounds)
    }
    
    func hit(_ point: CGPoint) -> Hit {
        
        let scale = window?.backingScaleFactor ?? 1.0
        let viewport = scene.camera.viewport
        
        let pixel = SIMD2<Float>(Float(point.x * scale),
                                 Float(point.y * scale))
        
        let ndc = SIMD3<Float>(2.0 * pixel.x / viewport.x - 1.0,
                               2.0 * pixel.y / viewport.y - 1.0,
                               0.0)
        
        let world = scene.camera.viewProjection.inverse * SIMD4<Float>(ndc, 1.0)
        
        return .init(.init(Double(world.x),
                           0.0,
                           Double(world.z)),
                     Double(scene.camera.lattice))
    }
}

public extension Proscenium {
    
    func mtkView(_: MTKView,
                 drawableSizeWillChange size: CGSize) {
        
        scene.camera.viewport = .init(Float(size.width),
                                      Float(size.height))
        
        becomeDirty()
    }
    
    func draw(in view: MTKView) {
        
        guard let buffer = queue.makeCommandBuffer(),
              let device,
              let descriptor = view.currentRenderPassDescriptor,
              let drawable = view.currentDrawable,
              let encoder = buffer.makeRenderCommandEncoder(descriptor: descriptor) else { return }
        
        // MARK: Render Start
        
        render(node: scene,
               parentTransform: matrix_identity_float4x4,
               bounds: scene.camera.bounds)
        
        // MARK: Render End
        
        encoder.endEncoding()
        
        buffer.present(drawable)
        
        buffer.commit()
    }
}

private extension Proscenium {
    
    func draw(node _: Node,
              mesh _: Mesh,
              transform _: simd_float4x4) {
        
        // TODO: Render node
    }
    
    func render(node: Node,
                parentTransform: simd_float4x4,
                bounds: Bounds) {
        
        if let component = node.get(component: BoundingVolumeComponent<Triangle>.self),
           !component.intersects(bounds) {
            
            return
        }
        
        let worldTransform = parentTransform * node.transform.matrix
        
        if let component = node.get(component: MeshComponent.self),
           !component.isHidden,
           let mesh = component.mesh {
            
            draw(node: node,
                 mesh: mesh,
                 transform: worldTransform)
        }
        
        for child in node.children {
            
            render(node: child,
                   parentTransform: worldTransform,
                   bounds: bounds)
        }
    }
}
