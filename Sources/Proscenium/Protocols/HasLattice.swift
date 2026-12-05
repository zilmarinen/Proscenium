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
                
                guard let component = child.get(component: LatticeComponent.self) else { continue }
                
                component.lattice = newValue.lattice
                
                guard let node = child as? IsSoilable else { continue }
                
                node.soilable.becomeDirty()
            }
        }
    }
}
