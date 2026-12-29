import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProductRemovedFromMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails.Tag
        public var productName: Dropbox.TeamLogProductLogInfo
        public var userName: Dropbox.TeamLogUserNameLogInfo

        public init(productName: Dropbox.TeamLogProductLogInfo, userName: Dropbox.TeamLogUserNameLogInfo) {
            self.productName = productName
            self.userName = userName
            self.tag = .productRemovedFromMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails.Tag, productName: Dropbox.TeamLogProductLogInfo, userName: Dropbox.TeamLogUserNameLogInfo) {
            self.tag = tag
            self.productName = productName
            self.userName = userName
        }
    }
}

extension Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productRemovedFromMemberDetails = "product_removed_from_member_details"
    }
}
