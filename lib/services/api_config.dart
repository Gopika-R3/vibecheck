/// Kept isolated so runtime configuration can be wired without touching UI.
class ApiConfig {
  const ApiConfig({this.openAiApiKey, this.claudeApiKey});
  final String? openAiApiKey;
  final String? claudeApiKey;
}
