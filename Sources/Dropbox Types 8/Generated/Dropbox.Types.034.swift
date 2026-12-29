public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDeleteSecondaryEmailsResult: Hashable, Sendable, JSON.Coded {
        public var results: [Dropbox.TeamUserDeleteResult]

        public init(results: [Dropbox.TeamUserDeleteResult]) {
            self.results = results
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamResendVerificationEmailResult: Hashable, Sendable, JSON.Coded {
        public var results: [Dropbox.TeamUserResendResult]

        public init(results: [Dropbox.TeamUserResendResult]) {
            self.results = results
        }
    }
}
