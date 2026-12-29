import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingPublicPolicyTypeInviteOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingPublicPolicyTypeInviteOnly.Tag

        public init() {
            self.tag = .inviteOnly
        }

        private init(tag: Dropbox.PaperSharingPublicPolicyTypeInviteOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingPublicPolicyTypeInviteOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingPublicPolicyTypeInviteOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteOnly = "invite_only"
    }
}
