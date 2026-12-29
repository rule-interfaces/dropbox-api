import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileMoveDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileMoveDetails.Tag
        public var relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]

        public init(relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.relocateActionDetails = relocateActionDetails
            self.tag = .fileMoveDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileMoveDetails.Tag, relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.tag = tag
            self.relocateActionDetails = relocateActionDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileMoveDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileMoveDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileMoveDetails = "file_move_details"
    }
}
