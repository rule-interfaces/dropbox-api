public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesPathOrLink: Hashable, Sendable, JSON.Coded {
        indirect case path(Dropbox.FilesPathOrLinkPath)
        indirect case link(Dropbox.FilesPathOrLinkLink)
        case other(JSON)
    }
}

extension Dropbox.FilesPathOrLink {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("link") { return .link(try Dropbox.FilesPathOrLinkLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilesPathOrLinkPath.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .path(let value): try Dropbox.FilesPathOrLinkPath.coder.json(value)
                case .link(let value): try Dropbox.FilesPathOrLinkLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
