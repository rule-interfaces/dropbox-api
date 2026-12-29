public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberAccessLevelResult: Hashable, Sendable, JSON.Coded {
        public var accessDetails: [Dropbox.SharingParentFolderAccessInfo]?
        public var accessLevel: Dropbox.SharingAccessLevel?
        public var warning: String?

        public init(accessDetails: [Dropbox.SharingParentFolderAccessInfo]? = nil, accessLevel: Dropbox.SharingAccessLevel? = nil, warning: String? = nil) {
            self.accessDetails = accessDetails
            self.accessLevel = accessLevel
            self.warning = warning
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListMemberDevicesResult: Hashable, Sendable, JSON.Coded {
        public var activeWebSessions: [Dropbox.TeamActiveWebSession]?
        public var desktopClientSessions: [Dropbox.TeamDesktopClientSession]?
        public var mobileClientSessions: [Dropbox.TeamMobileClientSession]?

        public init(
            activeWebSessions: [Dropbox.TeamActiveWebSession]? = nil,
            desktopClientSessions: [Dropbox.TeamDesktopClientSession]? = nil,
            mobileClientSessions: [Dropbox.TeamMobileClientSession]? = nil
        ) {
            self.activeWebSessions = activeWebSessions
            self.desktopClientSessions = desktopClientSessions
            self.mobileClientSessions = mobileClientSessions
        }
    }
}
