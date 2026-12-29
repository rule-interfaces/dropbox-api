import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEmmRefreshAuthToken: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken.Tag

        public init() {
            self.tag = .emmRefreshAuthToken
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmRefreshAuthToken = "emm_refresh_auth_token"
    }
}
