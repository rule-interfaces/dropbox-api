import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfFbInviteChangeRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole.Tag

        public init() {
            self.tag = .sfFbInviteChangeRole
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbInviteChangeRole = "sf_fb_invite_change_role"
    }
}
