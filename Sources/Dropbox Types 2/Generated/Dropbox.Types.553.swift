import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails.Tag

        public init() {
            self.tag = .paperEnabledUsersGroupRemovalDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperEnabledUsersGroupRemovalDetails = "paper_enabled_users_group_removal_details"
    }
}
