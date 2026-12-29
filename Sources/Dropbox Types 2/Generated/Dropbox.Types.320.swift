import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRestoreDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRestoreDetails.Tag

        public init() {
            self.tag = .fileRestoreDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRestoreDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRestoreDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRestoreDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRestoreDetails = "file_restore_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRevertDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRevertDetails.Tag

        public init() {
            self.tag = .fileRevertDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRevertDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRevertDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRevertDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRevertDetails = "file_revert_details"
    }
}
