public import Dropbox_Types_1
public import IETF_RFC_9110
package import JSON

extension Dropbox {
    @frozen public enum Root: Hashable, Sendable {
        case home
        case root(String)
        case namespace(String)
    }
}

extension Dropbox.Root {
    public static var name: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Dropbox-API-Path-Root") }

    package var json: JSON {
        switch self {
        case .home: .object([(".tag", .string("home"))])
        case .root(let id): .object([(".tag", .string("root")), ("root", .string(id))])
        case .namespace(let id): .object([(".tag", .string("namespace_id")), ("namespace_id", .string(id))])
        }
    }
}
