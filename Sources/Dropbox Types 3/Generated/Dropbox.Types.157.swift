import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfInviteGroup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfInviteGroup.Tag

        public init() {
            self.tag = .sfInviteGroup
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfInviteGroup.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfInviteGroup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfInviteGroup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfInviteGroup = "sf_invite_group"
    }
}
