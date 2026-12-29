public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberAddV2Arg: Hashable, Sendable, JSON.Coded {
        public var memberEmail: String
        public var isDirectoryRestricted: Bool?
        public var memberExternalId: String?
        public var memberGivenName: String?
        public var memberPersistentId: String?
        public var memberSurname: String?
        public var sendWelcomeEmail: Bool?
        public var roleIds: [String]?

        public init(
            memberEmail: String,
            isDirectoryRestricted: Bool? = nil,
            memberExternalId: String? = nil,
            memberGivenName: String? = nil,
            memberPersistentId: String? = nil,
            memberSurname: String? = nil,
            sendWelcomeEmail: Bool? = nil,
            roleIds: [String]? = nil
        ) {
            self.memberEmail = memberEmail
            self.isDirectoryRestricted = isDirectoryRestricted
            self.memberExternalId = memberExternalId
            self.memberGivenName = memberGivenName
            self.memberPersistentId = memberPersistentId
            self.memberSurname = memberSurname
            self.sendWelcomeEmail = sendWelcomeEmail
            self.roleIds = roleIds
        }
    }
}
