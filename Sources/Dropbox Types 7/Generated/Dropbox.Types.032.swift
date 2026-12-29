public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesContentSyncSettingArg: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var syncSetting: Dropbox.FilesSyncSettingArg

        public init(id: String, syncSetting: Dropbox.FilesSyncSettingArg) {
            self.id = id
            self.syncSetting = syncSetting
        }
    }
}
