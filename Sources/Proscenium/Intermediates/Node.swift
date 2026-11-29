//
//  Node.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Foundation

open class Node: Codable, Equatable, Hashable {
    
    internal(set) public weak var parent: Node?
    internal var children: Set<Node> = []
    
    public let id: String
    
    public init() {
        
        self.id = UUID().uuidString
    }
    
    public static func == (lhs: borrowing Node,
                           rhs: borrowing Node) -> Bool {
        
        lhs.id == rhs.id
    }
    
    open func hash(into hasher: inout Hasher) {
        
        hasher.combine(id)
    }
}

public extension Node {
    
    func addChild(_ node: Node) {
            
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
