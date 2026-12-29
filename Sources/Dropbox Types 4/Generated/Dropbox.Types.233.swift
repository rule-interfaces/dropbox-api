import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoRemoveLogoutUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoRemoveLogoutUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveLogoutUrl = "sso_remove_logout_url"
    }
}
