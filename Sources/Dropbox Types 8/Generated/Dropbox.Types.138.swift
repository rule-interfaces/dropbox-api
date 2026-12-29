public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMemberAddV2Result: Hashable, Sendable, JSON.Coded {
        indirect case teamLicenseLimit(Dropbox.TeamMemberAddV2ResultTeamLicenseLimit)
        indirect case freeTeamMemberLimitReached(Dropbox.TeamMemberAddV2ResultFreeTeamMemberLimitReached)
        indirect case userAlreadyOnTeam(Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam)
        indirect case userOnAnotherTeam(Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam)
        indirect case userAlreadyPaired(Dropbox.TeamMemberAddV2ResultUserAlreadyPaired)
        indirect case userMigrationFailed(Dropbox.TeamMemberAddV2ResultUserMigrationFailed)
        indirect case duplicateExternalMemberId(Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId)
        indirect case duplicateMemberPersistentId(Dropbox.TeamMemberAddV2ResultDuplicateMemberPersistentId)
        indirect case persistentIdDisabled(Dropbox.TeamMemberAddV2ResultPersistentIdDisabled)
        indirect case userCreationFailed(Dropbox.TeamMemberAddV2ResultUserCreationFailed)
        indirect case success(Dropbox.TeamMemberAddV2ResultSuccess)
        case other(JSON)
    }
}

extension Dropbox.TeamMemberAddV2Result {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamMemberAddV2ResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_license_limit") { return .teamLicenseLimit(try Dropbox.TeamMemberAddV2ResultTeamLicenseLimit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("free_team_member_limit_reached") {
                    return .freeTeamMemberLimitReached(try Dropbox.TeamMemberAddV2ResultFreeTeamMemberLimitReached.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("user_already_on_team") { return .userAlreadyOnTeam(try Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_on_another_team") { return .userOnAnotherTeam(try Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_already_paired") { return .userAlreadyPaired(try Dropbox.TeamMemberAddV2ResultUserAlreadyPaired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_migration_failed") { return .userMigrationFailed(try Dropbox.TeamMemberAddV2ResultUserMigrationFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("duplicate_external_member_id") {
                    return .duplicateExternalMemberId(try Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("duplicate_member_persistent_id") {
                    return .duplicateMemberPersistentId(try Dropbox.TeamMemberAddV2ResultDuplicateMemberPersistentId.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("persistent_id_disabled") { return .persistentIdDisabled(try Dropbox.TeamMemberAddV2ResultPersistentIdDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_creation_failed") { return .userCreationFailed(try Dropbox.TeamMemberAddV2ResultUserCreationFailed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamLicenseLimit(let value): try Dropbox.TeamMemberAddV2ResultTeamLicenseLimit.coder.json(value)
                case .freeTeamMemberLimitReached(let value): try Dropbox.TeamMemberAddV2ResultFreeTeamMemberLimitReached.coder.json(value)
                case .userAlreadyOnTeam(let value): try Dropbox.TeamMemberAddV2ResultUserAlreadyOnTeam.coder.json(value)
                case .userOnAnotherTeam(let value): try Dropbox.TeamMemberAddV2ResultUserOnAnotherTeam.coder.json(value)
                case .userAlreadyPaired(let value): try Dropbox.TeamMemberAddV2ResultUserAlreadyPaired.coder.json(value)
                case .userMigrationFailed(let value): try Dropbox.TeamMemberAddV2ResultUserMigrationFailed.coder.json(value)
                case .duplicateExternalMemberId(let value): try Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId.coder.json(value)
                case .duplicateMemberPersistentId(let value): try Dropbox.TeamMemberAddV2ResultDuplicateMemberPersistentId.coder.json(value)
                case .persistentIdDisabled(let value): try Dropbox.TeamMemberAddV2ResultPersistentIdDisabled.coder.json(value)
                case .userCreationFailed(let value): try Dropbox.TeamMemberAddV2ResultUserCreationFailed.coder.json(value)
                case .success(let value): try Dropbox.TeamMemberAddV2ResultSuccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
