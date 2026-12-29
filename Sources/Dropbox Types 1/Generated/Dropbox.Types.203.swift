import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.SharingVisibilityPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.SharingVisibilityTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
