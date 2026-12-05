//
//  HasLattice.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

public protocol HasLattice: Node {
    
    var lattice: LatticeComponent { get }
}

public extension HasLattice {
    
    var lattice: LatticeComponent {
        
        get {
            
            guard let component = get(component: LatticeComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            set(newValue)
            
            for child in children {
                
                child.lattice = newValue
                
                guard let node = child as? IsSoilable else { continue }
                
                node.soilable.becomeDirty()
            }
        }
    }
}
