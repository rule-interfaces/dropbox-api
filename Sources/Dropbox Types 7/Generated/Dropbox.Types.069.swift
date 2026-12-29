import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureValueHasTeamSelectiveSync: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureValueHasTeamSelectiveSync.Tag
        public var hasTeamSelectiveSync: Dropbox.TeamHasTeamSelectiveSyncValue

        public init(hasTeamSelectiveSync: Dropbox.TeamHasTeamSelectiveSyncValue) {
            self.hasTeamSelectiveSync = hasTeamSelectiveSync
            self.tag = .hasTeamSelectiveSync
        }

        private init(tag: Dropbox.TeamFeatureValueHasTeamSelectiveSync.Tag, hasTeamSelectiveSync: Dropbox.TeamHasTeamSelectiveSyncValue) {
            self.tag = tag
            self.hasTeamSelectiveSync = hasTeamSelectiveSync
        }
    }
}

extension Dropbox.TeamFeatureValueHasTeamSelectiveSync.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureValueHasTeamSelectiveSync {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamSelectiveSync = "has_team_selective_sync"
    }
}
