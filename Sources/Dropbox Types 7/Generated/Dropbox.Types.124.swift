import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashExternalUserOpenedStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails.Tag
        public var isInvited: Bool
        public var isVerified: Bool
        public var stackName: String
        public var stackSharingScope: Dropbox.TeamLogDashStackSharingScope
        public var stackOwnerTeamId: Int64?
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(
            isInvited: Bool,
            isVerified: Bool,
            stackName: String,
            stackSharingScope: Dropbox.TeamLogDashStackSharingScope,
            stackOwnerTeamId: Int64? = nil,
            stackType: Dropbox.TeamLogDashStackType? = nil
        ) {
            self.isInvited = isInvited
            self.isVerified = isVerified
            self.stackName = stackName
            self.stackSharingScope = stackSharingScope
            self.stackOwnerTeamId = stackOwnerTeamId
            self.stackType = stackType
            self.tag = .dashExternalUserOpenedStackDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails.Tag,
            isInvited: Bool,
            isVerified: Bool,
            stackName: String,
            stackSharingScope: Dropbox.TeamLogDashStackSharingScope,
            stackOwnerTeamId: Int64?,
            stackType: Dropbox.TeamLogDashStackType?
        ) {
            self.tag = tag
            self.isInvited = isInvited
            self.isVerified = isVerified
            self.stackName = stackName
            self.stackSharingScope = stackSharingScope
            self.stackOwnerTeamId = stackOwnerTeamId
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashExternalUserOpenedStackDetails = "dash_external_user_opened_stack_details"
    }
}
