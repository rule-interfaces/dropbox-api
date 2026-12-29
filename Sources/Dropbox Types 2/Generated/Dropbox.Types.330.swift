public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsRewindFolderDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsRewindFolderDetails.Tag
        public var rewindFolderTargetTsMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(rewindFolderTargetTsMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.rewindFolderTargetTsMs = rewindFolderTargetTsMs
            self.tag = .rewindFolderDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsRewindFolderDetails.Tag, rewindFolderTargetTsMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.tag = tag
            self.rewindFolderTargetTsMs = rewindFolderTargetTsMs
        }
    }
}

extension Dropbox.TeamLogEventDetailsRewindFolderDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsRewindFolderDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rewindFolderDetails = "rewind_folder_details"
    }
}
