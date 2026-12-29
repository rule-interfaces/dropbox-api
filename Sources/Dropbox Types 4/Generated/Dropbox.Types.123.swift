import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfFbInviteChangeRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfFbInviteChangeRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfFbInviteChangeRole
        }

        private init(tag: Dropbox.TeamLogEventTypeSfFbInviteChangeRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfFbInviteChangeRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfFbInviteChangeRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbInviteChangeRole = "sf_fb_invite_change_role"
    }
}
