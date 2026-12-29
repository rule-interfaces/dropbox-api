import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogUserLogInfoOther: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public var tag: String
        public var accountId: String?
        public var displayName: String?
        public var email: String?

        public init(tag: String, accountId: String? = nil, displayName: String? = nil, email: String? = nil) {
            self.tag = tag
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
        }
    }
}
