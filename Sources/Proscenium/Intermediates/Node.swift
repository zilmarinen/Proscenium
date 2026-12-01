//
//  Node.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Foundation
import simd

open class Node: Codable, Equatable, Hashable, HasTransform {
    
    internal enum CodingKeys: CodingKey {
        
        case id
    }
    
    internal(set) public var transform: simd_float4x4 = matrix_identity_float4x4
    
    internal(set) public weak var parent: Node?
    internal(set) public var children: Set<Node> = []
    
    public let id: String
    
    public init() {
        
        self.id = UUID().uuidString
    }
    
    public required init(from decoder: any Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.id = try container.decode(String.self,
                                       forKey: .id)
    }
    
    public func encode(to encoder: any Encoder) throws {
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(id,
                             forKey: .id)
    }
    
    open func hash(into hasher: inout Hasher) {
        
        hasher.combine(id)
    }
    
    internal func updateTransform() {}
}

public extension Node {
    
    static func == (lhs: borrowing Node,
                    rhs: borrowing Node) -> Bool {
        
        lhs.id == rhs.id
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
