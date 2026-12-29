import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActionDetailsTeamJoinDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActionDetailsTeamJoinDetails.Tag
        public var linkedApps: [Dropbox.TeamLogUserLinkedAppLogInfo]
        public var linkedDevices: [Dropbox.TeamLogLinkedDeviceLogInfo]
        public var linkedSharedFolders: [Dropbox.TeamLogFolderLogInfo]
        public var hasLinkedApps: Bool?
        public var hasLinkedDevices: Bool?
        public var hasLinkedSharedFolders: Bool?
        public var wasLinkedAppsTruncated: Bool?
        public var wasLinkedDevicesTruncated: Bool?
        public var wasLinkedSharedFoldersTruncated: Bool?

        public init(
            linkedApps: [Dropbox.TeamLogUserLinkedAppLogInfo],
            linkedDevices: [Dropbox.TeamLogLinkedDeviceLogInfo],
            linkedSharedFolders: [Dropbox.TeamLogFolderLogInfo],
            hasLinkedApps: Bool? = nil,
            hasLinkedDevices: Bool? = nil,
            hasLinkedSharedFolders: Bool? = nil,
            wasLinkedAppsTruncated: Bool? = nil,
            wasLinkedDevicesTruncated: Bool? = nil,
            wasLinkedSharedFoldersTruncated: Bool? = nil
        ) {
            self.linkedApps = linkedApps
            self.linkedDevices = linkedDevices
            self.linkedSharedFolders = linkedSharedFolders
            self.hasLinkedApps = hasLinkedApps
            self.hasLinkedDevices = hasLinkedDevices
            self.hasLinkedSharedFolders = hasLinkedSharedFolders
            self.wasLinkedAppsTruncated = wasLinkedAppsTruncated
            self.wasLinkedDevicesTruncated = wasLinkedDevicesTruncated
            self.wasLinkedSharedFoldersTruncated = wasLinkedSharedFoldersTruncated
            self.tag = .teamJoinDetails
        }

        private init(
            tag: Dropbox.TeamLogActionDetailsTeamJoinDetails.Tag,
            linkedApps: [Dropbox.TeamLogUserLinkedAppLogInfo],
            linkedDevices: [Dropbox.TeamLogLinkedDeviceLogInfo],
            linkedSharedFolders: [Dropbox.TeamLogFolderLogInfo],
            hasLinkedApps: Bool?,
            hasLinkedDevices: Bool?,
            hasLinkedSharedFolders: Bool?,
            wasLinkedAppsTruncated: Bool?,
            wasLinkedDevicesTruncated: Bool?,
            wasLinkedSharedFoldersTruncated: Bool?
        ) {
            self.tag = tag
            self.linkedApps = linkedApps
            self.linkedDevices = linkedDevices
            self.linkedSharedFolders = linkedSharedFolders
            self.hasLinkedApps = hasLinkedApps
            self.hasLinkedDevices = hasLinkedDevices
            self.hasLinkedSharedFolders = hasLinkedSharedFolders
            self.wasLinkedAppsTruncated = wasLinkedAppsTruncated
            self.wasLinkedDevicesTruncated = wasLinkedDevicesTruncated
            self.wasLinkedSharedFoldersTruncated = wasLinkedSharedFoldersTruncated
        }
    }
}

extension Dropbox.TeamLogActionDetailsTeamJoinDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActionDetailsTeamJoinDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamJoinDetails = "team_join_details"
    }
}
