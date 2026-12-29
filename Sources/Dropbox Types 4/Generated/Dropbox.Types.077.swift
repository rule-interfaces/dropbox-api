import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionExport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionExport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionExport
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionExport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionExport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionExport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionExport = "protect_action_export"
    }
}
