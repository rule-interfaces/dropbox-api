public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingRequestedLinkAccessLevel: Hashable, Sendable, JSON.Coded {
        indirect case viewer(Dropbox.SharingRequestedLinkAccessLevelViewer)
        indirect case editor(Dropbox.SharingRequestedLinkAccessLevelEditor)
        indirect case max(Dropbox.SharingRequestedLinkAccessLevelMax)
        indirect case `default`(Dropbox.SharingRequestedLinkAccessLevelDefault)
        case other(JSON)
    }
}

extension Dropbox.SharingRequestedLinkAccessLevel {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("viewer") { return .viewer(try Dropbox.SharingRequestedLinkAccessLevelViewer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editor") { return .editor(try Dropbox.SharingRequestedLinkAccessLevelEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("max") { return .max(try Dropbox.SharingRequestedLinkAccessLevelMax.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.SharingRequestedLinkAccessLevelDefault.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .viewer(let value): try Dropbox.SharingRequestedLinkAccessLevelViewer.coder.json(value)
                case .editor(let value): try Dropbox.SharingRequestedLinkAccessLevelEditor.coder.json(value)
                case .max(let value): try Dropbox.SharingRequestedLinkAccessLevelMax.coder.json(value)
                case .`default`(let value): try Dropbox.SharingRequestedLinkAccessLevelDefault.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
