import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAppLinkUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAppLinkUser.Tag

        public init() {
            self.tag = .appLinkUser
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAppLinkUser.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAppLinkUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAppLinkUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appLinkUser = "app_link_user"
    }
}
