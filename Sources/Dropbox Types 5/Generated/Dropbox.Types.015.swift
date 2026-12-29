public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingFileActionRequest: Hashable, Sendable, JSON.Coded {
        indirect case disableViewerInfo(Dropbox.SharingFileActionDisableViewerInfo)
        indirect case editContents(Dropbox.SharingFileActionEditContents)
        indirect case enableViewerInfo(Dropbox.SharingFileActionEnableViewerInfo)
        indirect case inviteViewer(Dropbox.SharingFileActionInviteViewer)
        indirect case inviteViewerNoComment(Dropbox.SharingFileActionInviteViewerNoComment)
        indirect case inviteEditor(Dropbox.SharingFileActionInviteEditor)
        indirect case unshare(Dropbox.SharingFileActionUnshare)
        indirect case relinquishMembership(Dropbox.SharingFileActionRelinquishMembership)
        indirect case shareLink(Dropbox.SharingFileActionShareLink)
        indirect case createLink(Dropbox.SharingFileActionCreateLink)
        indirect case createViewLink(Dropbox.SharingFileActionCreateViewLink)
        indirect case createEditLink(Dropbox.SharingFileActionCreateEditLink)
        case other(JSON)
    }
}

extension Dropbox.SharingFileActionRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disable_viewer_info") { return .disableViewerInfo(try Dropbox.SharingFileActionDisableViewerInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("edit_contents") { return .editContents(try Dropbox.SharingFileActionEditContents.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enable_viewer_info") { return .enableViewerInfo(try Dropbox.SharingFileActionEnableViewerInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_viewer") { return .inviteViewer(try Dropbox.SharingFileActionInviteViewer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_viewer_no_comment") { return .inviteViewerNoComment(try Dropbox.SharingFileActionInviteViewerNoComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_editor") { return .inviteEditor(try Dropbox.SharingFileActionInviteEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unshare") { return .unshare(try Dropbox.SharingFileActionUnshare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("relinquish_membership") { return .relinquishMembership(try Dropbox.SharingFileActionRelinquishMembership.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("share_link") { return .shareLink(try Dropbox.SharingFileActionShareLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_link") { return .createLink(try Dropbox.SharingFileActionCreateLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_view_link") { return .createViewLink(try Dropbox.SharingFileActionCreateViewLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_edit_link") { return .createEditLink(try Dropbox.SharingFileActionCreateEditLink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disableViewerInfo(let value): try Dropbox.SharingFileActionDisableViewerInfo.coder.json(value)
                case .editContents(let value): try Dropbox.SharingFileActionEditContents.coder.json(value)
                case .enableViewerInfo(let value): try Dropbox.SharingFileActionEnableViewerInfo.coder.json(value)
                case .inviteViewer(let value): try Dropbox.SharingFileActionInviteViewer.coder.json(value)
                case .inviteViewerNoComment(let value): try Dropbox.SharingFileActionInviteViewerNoComment.coder.json(value)
                case .inviteEditor(let value): try Dropbox.SharingFileActionInviteEditor.coder.json(value)
                case .unshare(let value): try Dropbox.SharingFileActionUnshare.coder.json(value)
                case .relinquishMembership(let value): try Dropbox.SharingFileActionRelinquishMembership.coder.json(value)
                case .shareLink(let value): try Dropbox.SharingFileActionShareLink.coder.json(value)
                case .createLink(let value): try Dropbox.SharingFileActionCreateLink.coder.json(value)
                case .createViewLink(let value): try Dropbox.SharingFileActionCreateViewLink.coder.json(value)
                case .createEditLink(let value): try Dropbox.SharingFileActionCreateEditLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
