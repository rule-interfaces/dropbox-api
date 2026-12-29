import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashExternalSharingPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashExternalSharingPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogDashExternalSharingPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashExternalSharingPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashExternalSharingPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultTeamFolderSyncPolicyDoNotSync: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync.Tag

        public init() {
            self.tag = .doNotSync
        }

        private init(tag: Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doNotSync = "do_not_sync"
    }
}
