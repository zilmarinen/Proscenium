//
//  ComponentCollection.swift
//  Proscenium
//
//  Created by Zack Brown on 03/12/2026.
//

@MainActor
internal class ComponentCollection: @MainActor Codable {
    
    private enum CodingKeys: CodingKey {
        
        case id
        case value
    }
    
    internal private(set) var components: [ObjectIdentifier: any Component] = [:]
    
    internal init() {
        
        self.components = .init()
    }
    
    internal required init(from decoder: any Decoder) throws {
        
        var container = try decoder.unkeyedContainer()
        
        while !container.isAtEnd {
            
            let entry = try container.nestedContainer(keyedBy: CodingKeys.self)
            let id = try entry.decode(String.self,
                                      forKey: .id)
            
            guard let type = ComponentRegister.types[id] else {
                
                throw DecodingError.dataCorruptedError(forKey: .id,
                                                       in: entry,
                                                       debugDescription: "Invalid Component Type for [\(id)]")
            }
            
            let component = try entry.decode(type,
                                             forKey: .value)
            
            let key = ObjectIdentifier(type)
            
            components[key] = component
        }
    }
    
    internal func encode(to encoder: any Encoder) throws {
        
        var container = encoder.unkeyedContainer()
        
        for (_, component) in components {
            
            var entry = container.nestedContainer(keyedBy: CodingKeys.self)
            
            try entry.encode(type(of: component).componentID,
                             forKey: .id)
            
            try entry.encode(component,
                             forKey: .value)
        }
    }
}

internal extension ComponentCollection {
    
    func get<T: Component>(component _: T.Type) -> T? {
        
        let key = ObjectIdentifier(T.self)
        
        return components[key] as? T
    }
    
    func has<T: Component>(component type: T.Type) -> Bool {
        
        get(component: type) != nil
    }
    
    func remove<T: Component>(component _: T.Type) {
        
        let key = ObjectIdentifier(T.self)
        
        components.removeValue(forKey: key)
    }
    
    func set<T: Component>(_ component: T) {
        
        let key = ObjectIdentifier(T.self)
        
        components[key] = component
    }
}
