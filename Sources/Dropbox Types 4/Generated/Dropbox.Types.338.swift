public import Coder
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLinkSettingsLogInfo: Hashable, Sendable, JSON.Coded {
        public var downloadable: Bool
        public var name: String
        public var passwordRequired: Bool
        public var requireEmail: Bool
        public var url: String
        public var expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(downloadable: Bool, name: String, passwordRequired: Bool, requireEmail: Bool, url: String, expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.downloadable = downloadable
            self.name = name
            self.passwordRequired = passwordRequired
            self.requireEmail = requireEmail
            self.url = url
            self.expireAt = expireAt
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamName: Hashable, Sendable, JSON.Coded {
        public var teamDisplayName: String
        public var teamLegalName: String

        public init(teamDisplayName: String, teamLegalName: String) {
            self.teamDisplayName = teamDisplayName
            self.teamLegalName = teamLegalName
        }
    }
}
