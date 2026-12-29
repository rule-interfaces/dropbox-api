public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListMembersDevicesResult: Hashable, Sendable, JSON.Coded {
        public var devices: [Dropbox.TeamMemberDevices]
        public var hasMore: Bool
        public var cursor: String?

        public init(devices: [Dropbox.TeamMemberDevices], hasMore: Bool, cursor: String? = nil) {
            self.devices = devices
            self.hasMore = hasMore
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListTeamDevicesResult: Hashable, Sendable, JSON.Coded {
        public var devices: [Dropbox.TeamMemberDevices]
        public var hasMore: Bool
        public var cursor: String?

        public init(devices: [Dropbox.TeamMemberDevices], hasMore: Bool, cursor: String? = nil) {
            self.devices = devices
            self.hasMore = hasMore
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeDeviceSessionBatchResult: Hashable, Sendable, JSON.Coded {
        public var revokeDevicesStatus: [Dropbox.TeamRevokeDeviceSessionStatus]

        public init(revokeDevicesStatus: [Dropbox.TeamRevokeDeviceSessionStatus]) {
            self.revokeDevicesStatus = revokeDevicesStatus
        }
    }
}
