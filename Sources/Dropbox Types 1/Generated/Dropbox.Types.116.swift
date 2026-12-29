import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureHasTeamSelectiveSync: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureHasTeamSelectiveSync.Tag

        public init() {
            self.tag = .hasTeamSelectiveSync
        }

        private init(tag: Dropbox.TeamFeatureHasTeamSelectiveSync.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamFeatureHasTeamSelectiveSync.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureHasTeamSelectiveSync {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamSelectiveSync = "has_team_selective_sync"
    }
}
