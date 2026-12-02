//
//  Node.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Foundation
import simd

@MainActor
open class Node: Hashable, HasTransform, Sendable {
    
    private var components: [ObjectIdentifier: any Component] = [:]
    
    public internal(set) var transform: simd_float4x4 = matrix_identity_float4x4
    
    public internal(set) weak var parent: Node?
    public internal(set) var children: Set<Node> = []
    
    public let id: String
    
    public init() {
        
        self.id = UUID().uuidString
    }
    
    open nonisolated func hash(into hasher: inout Hasher) {
        
        hasher.combine(id)
    }
}

public extension Node {
    
    nonisolated static func == (lhs: Node,
                                rhs: Node) -> Bool {
        
        lhs.id == rhs.id
    }
}

public extension Node {
    
    // MARK: Components
    
    func get<T: Component>(component _: T.Type) -> T? {
        
        let key = ObjectIdentifier(T.self)
        
        return components[key] as? T
    }
    
    func remove<T: Component>(component _: T.Type) {
        
        let key = ObjectIdentifier(T.self)
        
        components.removeValue(forKey: key)
    }
    
    func set<T: Component>(_ component: T) {
        
        let key = ObjectIdentifier(T.self)
        
        components[key] = component
    }
    
    // MARK: Hierarchy
    
    func add(child node: Node) {
        
        guard node.parent == nil,
              children.firstIndex(of: node) == nil else { return }
        
        node.parent = self
        
        children.insert(node)
    }
    
    func removeFromParent() {
        
        guard let parent,
              let index = parent.children.firstIndex(of: self) else { return }
        
        parent.children.remove(at: index)
        
        self.parent = nil
    }
}
