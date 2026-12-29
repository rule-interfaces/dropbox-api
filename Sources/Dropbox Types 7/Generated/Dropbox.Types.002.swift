public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadArg: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var autorename: Bool?
        public var clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mode: Dropbox.FilesWriteMode?
        public var mute: Bool?
        public var propertyGroups: [Dropbox.FilePropertiesPropertyGroup]?
        public var strictConflict: Bool?
        public var contentHash: String?

        public init(
            path: String,
            autorename: Bool? = nil,
            clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mode: Dropbox.FilesWriteMode? = nil,
            mute: Bool? = nil,
            propertyGroups: [Dropbox.FilePropertiesPropertyGroup]? = nil,
            strictConflict: Bool? = nil,
            contentHash: String? = nil
        ) {
            self.path = path
            self.autorename = autorename
            self.clientModified = clientModified
            self.mode = mode
            self.mute = mute
            self.propertyGroups = propertyGroups
            self.strictConflict = strictConflict
            self.contentHash = contentHash
        }
    }
}
