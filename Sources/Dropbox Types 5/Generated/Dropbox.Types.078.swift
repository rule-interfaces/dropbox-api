import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeDeviceSessionArgMobileClient: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRevokeDeviceSessionArgMobileClient.Tag
        public var sessionId: String
        public var teamMemberId: String

        public init(sessionId: String, teamMemberId: String) {
            self.sessionId = sessionId
            self.teamMemberId = teamMemberId
            self.tag = .mobileClient
        }

        private init(tag: Dropbox.TeamRevokeDeviceSessionArgMobileClient.Tag, sessionId: String, teamMemberId: String) {
            self.tag = tag
            self.sessionId = sessionId
            self.teamMemberId = teamMemberId
        }
    }
}

extension Dropbox.TeamRevokeDeviceSessionArgMobileClient.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRevokeDeviceSessionArgMobileClient {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobileClient = "mobile_client"
    }
}
