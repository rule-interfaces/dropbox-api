import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedVisibilityTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedVisibilityTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.SharingRequestedVisibilityTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedVisibilityTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedVisibilityTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
