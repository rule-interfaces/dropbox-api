import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync.Tag
        public var hasTeamSelectiveSync: Bool?

        public init(hasTeamSelectiveSync: Bool? = nil) {
            self.hasTeamSelectiveSync = hasTeamSelectiveSync
            self.tag = .hasTeamSelectiveSync
        }

        private init(tag: Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync.Tag, hasTeamSelectiveSync: Bool?) {
            self.tag = tag
            self.hasTeamSelectiveSync = hasTeamSelectiveSync
        }
    }
}

extension Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamSelectiveSync = "has_team_selective_sync"
    }
}
