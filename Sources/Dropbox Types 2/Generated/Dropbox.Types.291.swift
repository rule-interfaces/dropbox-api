import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmmRefreshAuthTokenDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails.Tag

        public init() {
            self.tag = .emmRefreshAuthTokenDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmRefreshAuthTokenDetails = "emm_refresh_auth_token_details"
    }
}
