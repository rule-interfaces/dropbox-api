public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddMember: Hashable, Sendable, JSON.Coded {
        public var member: Dropbox.SharingMemberSelectorRequest
        public var permissionLevel: Dropbox.PaperPaperDocPermissionLevelRequest?

        public init(member: Dropbox.SharingMemberSelectorRequest, permissionLevel: Dropbox.PaperPaperDocPermissionLevelRequest? = nil) {
            self.member = member
            self.permissionLevel = permissionLevel
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserMemberResult: Hashable, Sendable, JSON.Coded {
        public var member: Dropbox.SharingMemberSelector
        public var result: Dropbox.PaperAddPaperDocUserResult

        public init(member: Dropbox.SharingMemberSelector, result: Dropbox.PaperAddPaperDocUserResult) {
            self.member = member
            self.result = result
        }
    }
}
