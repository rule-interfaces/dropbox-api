public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesContentSyncSetting: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var syncSetting: Dropbox.FilesSyncSetting

        public init(id: String, syncSetting: Dropbox.FilesSyncSetting) {
            self.id = id
            self.syncSetting = syncSetting
        }
    }
}
