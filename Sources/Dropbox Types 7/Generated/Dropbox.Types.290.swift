import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogSharingFolderJoinPolicy
        public var previousValue: Dropbox.TeamLogSharingFolderJoinPolicy?

        public init(newValue: Dropbox.TeamLogSharingFolderJoinPolicy, previousValue: Dropbox.TeamLogSharingFolderJoinPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharingChangeFolderJoinPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails.Tag,
            newValue: Dropbox.TeamLogSharingFolderJoinPolicy,
            previousValue: Dropbox.TeamLogSharingFolderJoinPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeFolderJoinPolicyDetails = "sharing_change_folder_join_policy_details"
    }
}
