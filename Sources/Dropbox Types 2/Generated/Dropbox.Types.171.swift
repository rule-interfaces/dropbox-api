import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberChangeEmail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberChangeEmail.Tag

        public init() {
            self.tag = .memberChangeEmail
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberChangeEmail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeEmail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeEmail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeEmail = "member_change_email"
    }
}
