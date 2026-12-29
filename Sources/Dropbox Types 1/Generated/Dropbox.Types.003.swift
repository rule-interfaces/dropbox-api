public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSetProfilePhotoResult: Hashable, Sendable, JSON.Coded {
        public var profilePhotoUrl: String

        public init(profilePhotoUrl: String) {
            self.profilePhotoUrl = profilePhotoUrl
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthTokenFromOAuth1Result: Hashable, Sendable, JSON.Coded {
        public var oauth2Token: String

        public init(oauth2Token: String) {
            self.oauth2Token = oauth2Token
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckEchoArg: Hashable, Sendable, JSON.Coded {
        public var query: String?

        public init(query: String? = nil) {
            self.query = query
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckEchoResult: Hashable, Sendable, JSON.Coded {
        public var result: String?

        public init(result: String? = nil) {
            self.result = result
        }
    }
}
