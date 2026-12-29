import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly.Tag

        public init() {
            self.tag = .publicLoggedInOnly
        }

        private init(tag: Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicLoggedInOnly = "public_logged_in_only"
    }
}
