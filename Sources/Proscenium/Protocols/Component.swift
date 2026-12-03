//
//  Component.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

@MainActor
public protocol Component: Codable {
    
    static var componentID: String { get }
    
    static func register()
}

public extension Component {
    
    static func register() {
        
        ComponentRegister.register(component: self.self)
    }
}
