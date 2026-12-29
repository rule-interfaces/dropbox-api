import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileAddDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileAddDetails.Tag

        public init() {
            self.tag = .fileAddDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileAddDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileAddDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileAddDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAddDetails = "file_add_details"
    }
}
