import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudiencePublicLoggedInOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudiencePublicLoggedInOnly.Tag

        public init() {
            self.tag = .publicLoggedInOnly
        }

        private init(tag: Dropbox.SharingLinkAudiencePublicLoggedInOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudiencePublicLoggedInOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudiencePublicLoggedInOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicLoggedInOnly = "public_logged_in_only"
    }
}
