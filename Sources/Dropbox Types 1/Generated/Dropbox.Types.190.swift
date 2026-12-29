import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperFolderSharingPolicyTypeInviteOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperFolderSharingPolicyTypeInviteOnly.Tag

        public init() {
            self.tag = .inviteOnly
        }

        private init(tag: Dropbox.PaperFolderSharingPolicyTypeInviteOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperFolderSharingPolicyTypeInviteOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperFolderSharingPolicyTypeInviteOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteOnly = "invite_only"
    }
}
