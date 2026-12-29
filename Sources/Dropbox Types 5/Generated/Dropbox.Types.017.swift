public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingMemberActionRequest: Hashable, Sendable, JSON.Coded {
        indirect case leaveACopy(Dropbox.SharingMemberActionLeaveACopy)
        indirect case makeEditor(Dropbox.SharingMemberActionMakeEditor)
        indirect case makeOwner(Dropbox.SharingMemberActionMakeOwner)
        indirect case makeViewer(Dropbox.SharingMemberActionMakeViewer)
        indirect case makeViewerNoComment(Dropbox.SharingMemberActionMakeViewerNoComment)
        indirect case remove(Dropbox.SharingMemberActionRemove)
        case other(JSON)
    }
}

extension Dropbox.SharingMemberActionRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("leave_a_copy") { return .leaveACopy(try Dropbox.SharingMemberActionLeaveACopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("make_editor") { return .makeEditor(try Dropbox.SharingMemberActionMakeEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("make_owner") { return .makeOwner(try Dropbox.SharingMemberActionMakeOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("make_viewer") { return .makeViewer(try Dropbox.SharingMemberActionMakeViewer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("make_viewer_no_comment") { return .makeViewerNoComment(try Dropbox.SharingMemberActionMakeViewerNoComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove") { return .remove(try Dropbox.SharingMemberActionRemove.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .leaveACopy(let value): try Dropbox.SharingMemberActionLeaveACopy.coder.json(value)
                case .makeEditor(let value): try Dropbox.SharingMemberActionMakeEditor.coder.json(value)
                case .makeOwner(let value): try Dropbox.SharingMemberActionMakeOwner.coder.json(value)
                case .makeViewer(let value): try Dropbox.SharingMemberActionMakeViewer.coder.json(value)
                case .makeViewerNoComment(let value): try Dropbox.SharingMemberActionMakeViewerNoComment.coder.json(value)
                case .remove(let value): try Dropbox.SharingMemberActionRemove.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
