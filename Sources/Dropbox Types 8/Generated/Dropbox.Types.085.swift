public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamFeatureValue: Hashable, Sendable, JSON.Coded {
        indirect case uploadApiRateLimit(Dropbox.TeamFeatureValueUploadApiRateLimit)
        indirect case hasTeamSharedDropbox(Dropbox.TeamFeatureValueHasTeamSharedDropbox)
        indirect case hasTeamFileEvents(Dropbox.TeamFeatureValueHasTeamFileEvents)
        indirect case hasTeamSelectiveSync(Dropbox.TeamFeatureValueHasTeamSelectiveSync)
        indirect case hasDistinctMemberHomes(Dropbox.TeamFeatureValueHasDistinctMemberHomes)
        case other(JSON)
    }
}

extension Dropbox.TeamFeatureValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("upload_api_rate_limit") { return .uploadApiRateLimit(try Dropbox.TeamFeatureValueUploadApiRateLimit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_team_shared_dropbox") { return .hasTeamSharedDropbox(try Dropbox.TeamFeatureValueHasTeamSharedDropbox.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_team_file_events") { return .hasTeamFileEvents(try Dropbox.TeamFeatureValueHasTeamFileEvents.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_team_selective_sync") { return .hasTeamSelectiveSync(try Dropbox.TeamFeatureValueHasTeamSelectiveSync.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_distinct_member_homes") { return .hasDistinctMemberHomes(try Dropbox.TeamFeatureValueHasDistinctMemberHomes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uploadApiRateLimit(let value): try Dropbox.TeamFeatureValueUploadApiRateLimit.coder.json(value)
                case .hasTeamSharedDropbox(let value): try Dropbox.TeamFeatureValueHasTeamSharedDropbox.coder.json(value)
                case .hasTeamFileEvents(let value): try Dropbox.TeamFeatureValueHasTeamFileEvents.coder.json(value)
                case .hasTeamSelectiveSync(let value): try Dropbox.TeamFeatureValueHasTeamSelectiveSync.coder.json(value)
                case .hasDistinctMemberHomes(let value): try Dropbox.TeamFeatureValueHasDistinctMemberHomes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
