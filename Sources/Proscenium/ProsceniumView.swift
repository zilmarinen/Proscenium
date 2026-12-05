//
//  ProsceniumView.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import AppKit
import Deltille
import Euclid
import Metal
import MetalKit

public protocol ProsceniumViewEventHandler: NSView {
    
    func prosceniumView(didMoveFocus view: ProsceniumView,
                    from previous: Triangle,
                    to focus: Triangle)
}

@MainActor
open class ProsceniumView: MTKView, MTKViewDelegate {
    
    public var drawGrid: Bool = true {
        
        didSet {
            
            frameUniform.drawGrid = drawGrid ? 1.0 : 0.0
            
            becomeDirty()
        }
    }
    
    public var scene: Scene {
        
        didSet {
            
            becomeDirty()
        }
    }
    
    private let gridPipeline: MTLRenderPipelineState
    private let modelPipeline: MTLRenderPipelineState
    
    private let depthStencil: MTLDepthStencilState
    
    private var frameUniform = FrameUniform()
    
    private let library: MTLLibrary
    private let queue: MTLCommandQueue
    
    private weak var eventHandler: ProsceniumViewEventHandler?
    
    public init(_ lattice: Double = 1.0,
                eventHandler: ProsceniumViewEventHandler) {
        
        do {
            
            guard let device = MTLCreateSystemDefaultDevice(),
                  let queue = device.makeCommandQueue(),
                  let depthStencil = device.makeDepthStencilState(descriptor: .init(depthCompare: .less,
                                                                                    depthWrite: true)) else { throw CocoaError(.featureUnsupported) }
            
            let library = try device.makeDefaultLibrary(bundle: .module)
            
            self.eventHandler = eventHandler
            
            self.library = library
            self.queue = queue
            self.depthStencil = depthStencil
            
            self.gridPipeline = try device.makeRenderPipelineState(descriptor: .init(.grid,
                                                                                     library))
            self.modelPipeline = try device.makeRenderPipelineState(descriptor: .init(.model,
                                                                                      library))
            
            self.scene = .init(lattice)
            
            super.init(frame: .zero,
                       device: device)
        } catch {
            
            fatalError("Error initialising Metal: \(error)")
        }
        
        delegate = self
        depthStencilPixelFormat = .depth32Float
        enableSetNeedsDisplay = true
        isPaused = true
    }
    
    @available(*, unavailable)
    public required init(coder _: NSCoder) {
        
        fatalError("init(coder:) has not been implemented")
    }
}

public extension ProsceniumView {
    
    // MARK: Camera
    
    func pan(camera delta: CGPoint) {
        
        let previous = scene.camera.region
        
        let lattice = Float(scene.lattice.lattice)
        
        scene.camera.transform.position -= .init(x: Float(delta.x) / lattice,
                                                 y: 0.0,
                                                 z: Float(delta.y) / lattice)
        
        let focus = scene.camera.region
        
        if focus != previous {
            
            eventHandler?.prosceniumView(didMoveFocus: self,
                                         from: previous,
                                         to: focus)
        }
        
        becomeDirty()
    }
    
    // MARK: Hit Test
    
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
                     Double(scene.camera.lattice.lattice))
    }
    
    // MARK: Rendering
    
    func becomeDirty() {
        
        guard enableSetNeedsDisplay,
              !needsDisplay else { return }
        
        setNeedsDisplay(bounds)
    }
}

public extension ProsceniumView {
    
    // MARK: MTKViewDelegate
    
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
        
        // MARK: Frame Uniforms
        
        let viewProjection = scene.camera.viewProjection
        
        frameUniform.lattice = .init(scene.lattice.lattice)
        frameUniform.viewProjection = viewProjection
        frameUniform.inverseViewProjection = viewProjection.inverse
        
        // MARK: Grid
        
        encoder.setRenderPipelineState(gridPipeline)
        
        encoder.set(fragment: frameUniform,
                    index: .frame)
        
        encoder.drawPrimitives(type: .triangle,
                               vertexStart: 0,
                               vertexCount: 3)
        
        // MARK: Scene
        
        encoder.setRenderPipelineState(modelPipeline)
        encoder.setDepthStencilState(depthStencil)
        
        encoder.set(vertex: frameUniform,
                    index: .frame)
        
        scene.update()
        
        render(node: scene,
               parentTransform: matrix_identity_float4x4,
               bounds: scene.camera.bounds,
               device: device,
               encoder: encoder)
        
        // MARK: Render
        
        encoder.endEncoding()
        
        buffer.present(drawable)
        
        buffer.commit()
    }
}

private extension ProsceniumView {
    
    func draw(node: HasMesh,
              meshComponent component: MeshComponent,
              transform: simd_float4x4,
              device: MTLDevice,
              encoder: MTLRenderCommandEncoder) {
        
        guard let mesh = component.mesh,
              !mesh.isEmpty else { return }
        
        // MARK: Object Uniforms
        
        let uniform = ObjectUniform(model: transform)
        
        // MARK: Model
        
        guard let buffer = (component.buffer ?? device.makeBuffer(bytes: mesh.vertices,
                                                                  length: mesh.length)) else { return }
        
        node.mesh.buffer = buffer
        
        encoder.set(vertex: uniform,
                    index: .model)
        
        encoder.set(vertex: buffer,
                    index: .mesh)
     
        encoder.drawPrimitives(type: .triangle,
                               vertexStart: 0,
                               vertexCount: mesh.vertexCount)
    }
    
    func render(node: Node,
                parentTransform: simd_float4x4,
                bounds: Bounds,
                device: MTLDevice,
                encoder: MTLRenderCommandEncoder) {
        
        if let component = node.get(component: BoundingVolumeComponent<Triangle>.self),
           !component.intersects(bounds) {
            
            return
        }
        
        let worldTransform = parentTransform * node.transform.matrix
        
        if let component = node.get(component: MeshComponent.self),
           let node = node as? HasMesh,
           !component.isHidden {
            
            draw(node: node,
                 meshComponent: component,
                 transform: worldTransform,
                 device: device,
                 encoder: encoder)
        }
        
        for child in node.children {
            
            render(node: child,
                   parentTransform: worldTransform,
                   bounds: bounds,
                   device: device,
                   encoder: encoder)
        }
    }
}
