public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUnlockFileArg: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenidUserInfoResult: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var emailVerified: Bool?
        public var familyName: String?
        public var givenName: String?
        public var iss: String?
        public var sub: String?

        public init(email: String? = nil, emailVerified: Bool? = nil, familyName: String? = nil, givenName: String? = nil, iss: String? = nil, sub: String? = nil) {
            self.email = email
            self.emailVerified = emailVerified
            self.familyName = familyName
            self.givenName = givenName
            self.iss = iss
            self.sub = sub
        }
    }
}
