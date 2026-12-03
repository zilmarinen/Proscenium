//
//  Node.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Foundation
import simd

@MainActor
open class Node: @MainActor Codable, Hashable, HasTransform, Sendable {
    
    private enum CodingKeys: CodingKey {
     
        case children
        case components
        case id
    }
    
    private var components = ComponentCollection()
    
    public internal(set) weak var parent: Node?
    public internal(set) var children: Set<Node> = []
    
    public let id: UUID
    
    public init() {
        
        self.id = .init()
        
        set(TransformComponent())
    }
    
    required public init(from decoder: any Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.children = try container.decode(Set<Node>.self,
                                             forKey: .children)
        
        self.components = try container.decode(ComponentCollection.self,
                                               forKey: .components)
        
        self.id = try container.decode(UUID.self,
                                       forKey: .id)
        
        children.forEach {
            
            $0.parent = self
        }
    }
    
    open func encode(to encoder: any Encoder) throws {
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(self.children,
                             forKey: .children)
        
        try container.encode(self.components,
                             forKey: .components)
        
        try container.encode(self.id,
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
    
    func get<T: Component>(component type: T.Type) -> T? {
        
        components.get(component: type)
    }
    
    func remove<T: Component>(component type: T.Type) {
        
        components.remove(component: type)
    }
    
    func set<T: Component>(_ component: T) {
        
        components.set(component)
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
