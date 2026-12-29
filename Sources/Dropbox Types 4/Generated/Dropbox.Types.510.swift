import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMicrosoftOfficeAddinPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMicrosoftOfficeAddinPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogMicrosoftOfficeAddinPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMicrosoftOfficeAddinPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMicrosoftOfficeAddinPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMultiTeamIdentityPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMultiTeamIdentityPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogMultiTeamIdentityPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMultiTeamIdentityPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMultiTeamIdentityPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
