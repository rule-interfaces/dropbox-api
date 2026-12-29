public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberDevices: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String
        public var desktopClients: [Dropbox.TeamDesktopClientSession]?
        public var mobileClients: [Dropbox.TeamMobileClientSession]?
        public var webSessions: [Dropbox.TeamActiveWebSession]?

        public init(
            teamMemberId: String,
            desktopClients: [Dropbox.TeamDesktopClientSession]? = nil,
            mobileClients: [Dropbox.TeamMobileClientSession]? = nil,
            webSessions: [Dropbox.TeamActiveWebSession]? = nil
        ) {
            self.teamMemberId = teamMemberId
            self.desktopClients = desktopClients
            self.mobileClients = mobileClients
            self.webSessions = webSessions
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeDeviceSessionStatus: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errorType: Dropbox.TeamRevokeDeviceSessionError?

        public init(success: Bool, errorType: Dropbox.TeamRevokeDeviceSessionError? = nil) {
            self.success = success
            self.errorType = errorType
        }
    }
}
