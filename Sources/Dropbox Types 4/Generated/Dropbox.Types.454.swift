import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubSharedLinkAudiencePublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubSharedLinkAudiencePublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.TeamLogMediaHubSharedLinkAudiencePublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudiencePublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudiencePublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}
