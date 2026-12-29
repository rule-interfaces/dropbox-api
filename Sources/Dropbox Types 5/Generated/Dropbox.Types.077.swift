import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeDeviceSessionArgDesktopClient: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRevokeDeviceSessionArgDesktopClient.Tag
        public var sessionId: String
        public var teamMemberId: String
        public var deleteOnUnlink: Bool?

        public init(sessionId: String, teamMemberId: String, deleteOnUnlink: Bool? = nil) {
            self.sessionId = sessionId
            self.teamMemberId = teamMemberId
            self.deleteOnUnlink = deleteOnUnlink
            self.tag = .desktopClient
        }

        private init(tag: Dropbox.TeamRevokeDeviceSessionArgDesktopClient.Tag, sessionId: String, teamMemberId: String, deleteOnUnlink: Bool?) {
            self.tag = tag
            self.sessionId = sessionId
            self.teamMemberId = teamMemberId
            self.deleteOnUnlink = deleteOnUnlink
        }
    }
}

extension Dropbox.TeamRevokeDeviceSessionArgDesktopClient.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRevokeDeviceSessionArgDesktopClient {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case desktopClient = "desktop_client"
    }
}
