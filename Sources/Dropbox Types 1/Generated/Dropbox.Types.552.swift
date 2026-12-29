import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultTeamFolderSyncPolicySync: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultTeamFolderSyncPolicySync.Tag

        public init() {
            self.tag = .sync
        }

        private init(tag: Dropbox.TeamLogDefaultTeamFolderSyncPolicySync.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultTeamFolderSyncPolicySync.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultTeamFolderSyncPolicySync {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sync
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceApprovalsPolicyLimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDeviceApprovalsPolicyLimited.Tag

        public init() {
            self.tag = .limited
        }

        private init(tag: Dropbox.TeamLogDeviceApprovalsPolicyLimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDeviceApprovalsPolicyLimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDeviceApprovalsPolicyLimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limited
    }
}
