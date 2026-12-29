import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogIdentifierTypeFacebookProfileName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogIdentifierTypeFacebookProfileName.Tag

        public init() {
            self.tag = .facebookProfileName
        }

        private init(tag: Dropbox.TeamLogIdentifierTypeFacebookProfileName.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogIdentifierTypeFacebookProfileName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogIdentifierTypeFacebookProfileName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case facebookProfileName = "facebook_profile_name"
    }
}
