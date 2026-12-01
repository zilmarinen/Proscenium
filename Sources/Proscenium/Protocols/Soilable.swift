//
//  Soilable.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

public protocol Soilable: AnyObject {
    
    var isDirty: Bool { get set }
    
    func becomeDirty()
    func clean()
}

internal extension Soilable {
    
    func becomeDirty() {
        
        guard !isDirty else { return }
        
        isDirty = true
    }
}
