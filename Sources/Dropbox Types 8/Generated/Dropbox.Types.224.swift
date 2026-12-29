public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalUserLogInfo: Hashable, Sendable, JSON.Coded {
        public var identifierType: Dropbox.TeamLogIdentifierType
        public var userIdentifier: String

        public init(identifierType: Dropbox.TeamLogIdentifierType, userIdentifier: String) {
            self.identifierType = identifierType
            self.userIdentifier = userIdentifier
        }
    }
}
