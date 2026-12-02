//
//  SoilableComponent.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

public struct SoilableComponent: Component {
    
    public internal(set) var isDirty: Bool = false
    
    public init(_ isDirty: Bool = false) {
        
        self.isDirty = isDirty
    }
}

public extension SoilableComponent {
    
    mutating func becomeDirty() {
        
        guard !isDirty else { return }
        
        isDirty = true
    }
    
    mutating func clean() {
        
        isDirty = false
    }
}
