import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileAddFromAutomation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileAddFromAutomation.Tag

        public init() {
            self.tag = .fileAddFromAutomation
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileAddFromAutomation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileAddFromAutomation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileAddFromAutomation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAddFromAutomation = "file_add_from_automation"
    }
}
