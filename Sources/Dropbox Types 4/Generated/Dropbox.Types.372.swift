import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodTwoFactorAuthentication: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodTwoFactorAuthentication.Tag

        public init() {
            self.tag = .twoFactorAuthentication
        }

        private init(tag: Dropbox.TeamLogLoginMethodTwoFactorAuthentication.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodTwoFactorAuthentication.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodTwoFactorAuthentication {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twoFactorAuthentication = "two_factor_authentication"
    }
}
