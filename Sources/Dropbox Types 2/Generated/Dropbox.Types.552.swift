import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails.Tag

        public init() {
            self.tag = .paperEnabledUsersGroupAdditionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperEnabledUsersGroupAdditionDetails = "paper_enabled_users_group_addition_details"
    }
}
