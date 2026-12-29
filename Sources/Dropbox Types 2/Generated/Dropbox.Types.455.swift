import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoteShareReceiveDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoteShareReceiveDetails.Tag

        public init() {
            self.tag = .noteShareReceiveDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsNoteShareReceiveDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoteShareReceiveDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoteShareReceiveDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteShareReceiveDetails = "note_share_receive_details"
    }
}
