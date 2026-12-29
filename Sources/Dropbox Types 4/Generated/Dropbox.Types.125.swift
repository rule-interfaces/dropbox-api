import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfInviteGroup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfInviteGroup.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfInviteGroup
        }

        private init(tag: Dropbox.TeamLogEventTypeSfInviteGroup.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfInviteGroup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfInviteGroup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfInviteGroup = "sf_invite_group"
    }
}
