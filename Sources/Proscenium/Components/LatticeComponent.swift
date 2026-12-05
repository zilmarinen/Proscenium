//
//  LatticeComponent.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

public class LatticeComponent: @MainActor Component {
    
    public static let componentID: String = "Lattice"
    
    public let lattice: Double
    
    public init(_ lattice: Double = 1.0) {
        
        self.lattice = lattice
    }
}
