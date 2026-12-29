public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingAccessInheritanceRequest: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Dropbox.SharingAccessInheritanceInherit)
        indirect case noInherit(Dropbox.SharingAccessInheritanceNoInherit)
        case other(JSON)
    }
}

extension Dropbox.SharingAccessInheritanceRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("inherit") { return .inherit(try Dropbox.SharingAccessInheritanceInherit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_inherit") { return .noInherit(try Dropbox.SharingAccessInheritanceNoInherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Dropbox.SharingAccessInheritanceInherit.coder.json(value)
                case .noInherit(let value): try Dropbox.SharingAccessInheritanceNoInherit.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
