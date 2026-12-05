//
//  Node.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Foundation
import simd

@MainActor
open class Node: @MainActor Codable, Hashable, HasLattice, HasTransform, Sendable {
    
    private enum CodingKeys: CodingKey {
        
        case children
        case components
        case id
    }
    
    private var components = ComponentCollection()
    
    public internal(set) weak var parent: Node?
    public internal(set) var children: Set<Node> = []
    
    public let id: UUID
    
    public init(_ lattice: Double = 1.0) {
        
        self.id = .init()
        
        set(LatticeComponent(lattice))
        set(TransformComponent())
    }
    
    public required init(from decoder: any Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.children = try container.decode(Set<Node>.self,
                                             forKey: .children)
        
        self.components = try container.decode(ComponentCollection.self,
                                               forKey: .components)
        
        self.id = try container.decode(UUID.self,
                                       forKey: .id)
        
        for child in children {
            
            child.parent = self
        }
    }
    
    open func encode(to encoder: any Encoder) throws {
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(children,
                             forKey: .children)
        
        try container.encode(components,
                             forKey: .components)
        
        try container.encode(id,
                             forKey: .id)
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
    
    func children<T: Component>(with type: T.Type) -> Set<Node> {
        
        children.reduce(into: Set<Node>()) { result, child in
            
            if child.has(component: type) {
                
                result.insert(child)
            }
            
            result.formUnion(child.children(with: type))
        }
    }
    
    func get<T: Component>(component type: T.Type) -> T? {
        
        components.get(component: type)
    }
    
    func has<T: Component>(component type: T.Type) -> Bool {
        
        components.has(component: type)
    }
    
    func remove(component type: (some Component).Type) {
        
        components.remove(component: type)
    }
    
    func set(_ component: some Component) {
        
        components.set(component)
    }
    
    // MARK: Hierarchy
    
    func add(child node: Node) {
        
        guard node.parent == nil,
              children.firstIndex(of: node) == nil else { return }
        
        node.parent = self
        node.lattice = lattice
        
        children.insert(node)
    }
    
    func removeFromParent() {
        
        guard let parent,
              let index = parent.children.firstIndex(of: self) else { return }
        
        parent.children.remove(at: index)
        
        self.parent = nil
    }
}
