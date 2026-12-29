import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingTeamPolicyTypeInviteOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingTeamPolicyTypeInviteOnly.Tag

        public init() {
            self.tag = .inviteOnly
        }

        private init(tag: Dropbox.PaperSharingTeamPolicyTypeInviteOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingTeamPolicyTypeInviteOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingTeamPolicyTypeInviteOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteOnly = "invite_only"
    }
}
