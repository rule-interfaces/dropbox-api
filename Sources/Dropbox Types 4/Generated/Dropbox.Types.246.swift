import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDesktopPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDesktopPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDesktopPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDesktopPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDesktopPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDesktopPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDesktopPolicyChanged = "paper_desktop_policy_changed"
    }
}
