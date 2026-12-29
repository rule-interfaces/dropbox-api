import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails.Tag
        public var newValue: Dropbox.TeamLogSpaceLimitsStatus
        public var previousValue: Dropbox.TeamLogSpaceLimitsStatus

        public init(newValue: Dropbox.TeamLogSpaceLimitsStatus, previousValue: Dropbox.TeamLogSpaceLimitsStatus) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberSpaceLimitsChangeStatusDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails.Tag, newValue: Dropbox.TeamLogSpaceLimitsStatus, previousValue: Dropbox.TeamLogSpaceLimitsStatus) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeStatusDetails = "member_space_limits_change_status_details"
    }
}
