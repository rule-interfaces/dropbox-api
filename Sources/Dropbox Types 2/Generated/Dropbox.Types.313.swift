import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileAddFromAutomationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails.Tag

        public init() {
            self.tag = .fileAddFromAutomationDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAddFromAutomationDetails = "file_add_from_automation_details"
    }
}
