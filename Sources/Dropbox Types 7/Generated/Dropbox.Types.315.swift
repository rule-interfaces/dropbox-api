import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGuestAdminChangeStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails.Tag
        public var actionDetails: Dropbox.TeamLogTrustedTeamsRequestAction
        public var isGuest: Bool
        public var newValue: Dropbox.TeamLogTrustedTeamsRequestState
        public var previousValue: Dropbox.TeamLogTrustedTeamsRequestState
        public var guestTeamName: String?
        public var hostTeamName: String?

        public init(
            actionDetails: Dropbox.TeamLogTrustedTeamsRequestAction,
            isGuest: Bool,
            newValue: Dropbox.TeamLogTrustedTeamsRequestState,
            previousValue: Dropbox.TeamLogTrustedTeamsRequestState,
            guestTeamName: String? = nil,
            hostTeamName: String? = nil
        ) {
            self.actionDetails = actionDetails
            self.isGuest = isGuest
            self.newValue = newValue
            self.previousValue = previousValue
            self.guestTeamName = guestTeamName
            self.hostTeamName = hostTeamName
            self.tag = .guestAdminChangeStatusDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails.Tag,
            actionDetails: Dropbox.TeamLogTrustedTeamsRequestAction,
            isGuest: Bool,
            newValue: Dropbox.TeamLogTrustedTeamsRequestState,
            previousValue: Dropbox.TeamLogTrustedTeamsRequestState,
            guestTeamName: String?,
            hostTeamName: String?
        ) {
            self.tag = tag
            self.actionDetails = actionDetails
            self.isGuest = isGuest
            self.newValue = newValue
            self.previousValue = previousValue
            self.guestTeamName = guestTeamName
            self.hostTeamName = hostTeamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminChangeStatusDetails = "guest_admin_change_status_details"
    }
}
