public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingAccessLevelRequest: Hashable, Sendable, JSON.Coded {
        indirect case owner(Dropbox.SharingAccessLevelOwner)
        indirect case editor(Dropbox.SharingAccessLevelEditor)
        indirect case viewer(Dropbox.SharingAccessLevelViewer)
        indirect case viewerNoComment(Dropbox.SharingAccessLevelViewerNoComment)
        indirect case traverse(Dropbox.SharingAccessLevelTraverse)
        indirect case noAccess(Dropbox.SharingAccessLevelNoAccess)
        case other(JSON)
    }
}

extension Dropbox.SharingAccessLevelRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("owner") { return .owner(try Dropbox.SharingAccessLevelOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editor") { return .editor(try Dropbox.SharingAccessLevelEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("viewer") { return .viewer(try Dropbox.SharingAccessLevelViewer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("viewer_no_comment") { return .viewerNoComment(try Dropbox.SharingAccessLevelViewerNoComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("traverse") { return .traverse(try Dropbox.SharingAccessLevelTraverse.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_access") { return .noAccess(try Dropbox.SharingAccessLevelNoAccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .owner(let value): try Dropbox.SharingAccessLevelOwner.coder.json(value)
                case .editor(let value): try Dropbox.SharingAccessLevelEditor.coder.json(value)
                case .viewer(let value): try Dropbox.SharingAccessLevelViewer.coder.json(value)
                case .viewerNoComment(let value): try Dropbox.SharingAccessLevelViewerNoComment.coder.json(value)
                case .traverse(let value): try Dropbox.SharingAccessLevelTraverse.coder.json(value)
                case .noAccess(let value): try Dropbox.SharingAccessLevelNoAccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
