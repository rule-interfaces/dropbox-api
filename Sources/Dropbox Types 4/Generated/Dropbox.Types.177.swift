import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkSettingsAddPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkSettingsAddPassword
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAddPassword = "shared_link_settings_add_password"
    }
}
