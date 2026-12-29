public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingFolderActionRequest: Hashable, Sendable, JSON.Coded {
        indirect case changeOptions(Dropbox.SharingFolderActionChangeOptions)
        indirect case disableViewerInfo(Dropbox.SharingFolderActionDisableViewerInfo)
        indirect case editContents(Dropbox.SharingFolderActionEditContents)
        indirect case enableViewerInfo(Dropbox.SharingFolderActionEnableViewerInfo)
        indirect case inviteEditor(Dropbox.SharingFolderActionInviteEditor)
        indirect case inviteViewer(Dropbox.SharingFolderActionInviteViewer)
        indirect case inviteViewerNoComment(Dropbox.SharingFolderActionInviteViewerNoComment)
        indirect case relinquishMembership(Dropbox.SharingFolderActionRelinquishMembership)
        indirect case unmount(Dropbox.SharingFolderActionUnmount)
        indirect case unshare(Dropbox.SharingFolderActionUnshare)
        indirect case leaveACopy(Dropbox.SharingFolderActionLeaveACopy)
        indirect case shareLink(Dropbox.SharingFolderActionShareLink)
        indirect case createLink(Dropbox.SharingFolderActionCreateLink)
        indirect case createViewLink(Dropbox.SharingFolderActionCreateViewLink)
        indirect case createEditLink(Dropbox.SharingFolderActionCreateEditLink)
        indirect case setAccessInheritance(Dropbox.SharingFolderActionSetAccessInheritance)
        case other(JSON)
    }
}

extension Dropbox.SharingFolderActionRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("change_options") { return .changeOptions(try Dropbox.SharingFolderActionChangeOptions.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disable_viewer_info") { return .disableViewerInfo(try Dropbox.SharingFolderActionDisableViewerInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("edit_contents") { return .editContents(try Dropbox.SharingFolderActionEditContents.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enable_viewer_info") { return .enableViewerInfo(try Dropbox.SharingFolderActionEnableViewerInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_editor") { return .inviteEditor(try Dropbox.SharingFolderActionInviteEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_viewer") { return .inviteViewer(try Dropbox.SharingFolderActionInviteViewer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_viewer_no_comment") { return .inviteViewerNoComment(try Dropbox.SharingFolderActionInviteViewerNoComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("relinquish_membership") { return .relinquishMembership(try Dropbox.SharingFolderActionRelinquishMembership.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unmount") { return .unmount(try Dropbox.SharingFolderActionUnmount.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unshare") { return .unshare(try Dropbox.SharingFolderActionUnshare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("leave_a_copy") { return .leaveACopy(try Dropbox.SharingFolderActionLeaveACopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("share_link") { return .shareLink(try Dropbox.SharingFolderActionShareLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_link") { return .createLink(try Dropbox.SharingFolderActionCreateLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_view_link") { return .createViewLink(try Dropbox.SharingFolderActionCreateViewLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_edit_link") { return .createEditLink(try Dropbox.SharingFolderActionCreateEditLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("set_access_inheritance") { return .setAccessInheritance(try Dropbox.SharingFolderActionSetAccessInheritance.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .changeOptions(let value): try Dropbox.SharingFolderActionChangeOptions.coder.json(value)
                case .disableViewerInfo(let value): try Dropbox.SharingFolderActionDisableViewerInfo.coder.json(value)
                case .editContents(let value): try Dropbox.SharingFolderActionEditContents.coder.json(value)
                case .enableViewerInfo(let value): try Dropbox.SharingFolderActionEnableViewerInfo.coder.json(value)
                case .inviteEditor(let value): try Dropbox.SharingFolderActionInviteEditor.coder.json(value)
                case .inviteViewer(let value): try Dropbox.SharingFolderActionInviteViewer.coder.json(value)
                case .inviteViewerNoComment(let value): try Dropbox.SharingFolderActionInviteViewerNoComment.coder.json(value)
                case .relinquishMembership(let value): try Dropbox.SharingFolderActionRelinquishMembership.coder.json(value)
                case .unmount(let value): try Dropbox.SharingFolderActionUnmount.coder.json(value)
                case .unshare(let value): try Dropbox.SharingFolderActionUnshare.coder.json(value)
                case .leaveACopy(let value): try Dropbox.SharingFolderActionLeaveACopy.coder.json(value)
                case .shareLink(let value): try Dropbox.SharingFolderActionShareLink.coder.json(value)
                case .createLink(let value): try Dropbox.SharingFolderActionCreateLink.coder.json(value)
                case .createViewLink(let value): try Dropbox.SharingFolderActionCreateViewLink.coder.json(value)
                case .createEditLink(let value): try Dropbox.SharingFolderActionCreateEditLink.coder.json(value)
                case .setAccessInheritance(let value): try Dropbox.SharingFolderActionSetAccessInheritance.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
