import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProductAssignedToMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails.Tag
        public var productName: Dropbox.TeamLogProductLogInfo
        public var userName: Dropbox.TeamLogUserNameLogInfo

        public init(productName: Dropbox.TeamLogProductLogInfo, userName: Dropbox.TeamLogUserNameLogInfo) {
            self.productName = productName
            self.userName = userName
            self.tag = .productAssignedToMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails.Tag, productName: Dropbox.TeamLogProductLogInfo, userName: Dropbox.TeamLogUserNameLogInfo) {
            self.tag = tag
            self.productName = productName
            self.userName = userName
        }
    }
}

extension Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAssignedToMemberDetails = "product_assigned_to_member_details"
    }
}
