public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingLinkAccessLevel: Hashable, Sendable, JSON.Coded {
        indirect case viewer(Dropbox.SharingLinkAccessLevelViewer)
        indirect case editor(Dropbox.SharingLinkAccessLevelEditor)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkAccessLevel {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("viewer") { return .viewer(try Dropbox.SharingLinkAccessLevelViewer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editor") { return .editor(try Dropbox.SharingLinkAccessLevelEditor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .viewer(let value): try Dropbox.SharingLinkAccessLevelViewer.coder.json(value)
                case .editor(let value): try Dropbox.SharingLinkAccessLevelEditor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
