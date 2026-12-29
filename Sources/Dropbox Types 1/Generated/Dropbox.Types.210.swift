import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudiencePublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudiencePublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.SharingLinkAudiencePublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudiencePublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudiencePublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.SharingLinkAudienceTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
