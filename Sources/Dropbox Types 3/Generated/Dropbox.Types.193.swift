import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFolderDeclineInvitation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation.Tag

        public init() {
            self.tag = .sharedFolderDeclineInvitation
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderDeclineInvitation = "shared_folder_decline_invitation"
    }
}
