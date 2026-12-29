import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmRefreshAuthToken: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmRefreshAuthToken.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmRefreshAuthToken
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmRefreshAuthToken.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmRefreshAuthToken.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmRefreshAuthToken {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmRefreshAuthToken = "emm_refresh_auth_token"
    }
}
