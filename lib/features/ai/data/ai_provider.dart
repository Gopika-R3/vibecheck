/// Contract for future OpenAI/Claude integrations.
/// Infrastructure implementations belong in this feature's data layer.
abstract interface class AiProvider {
  Future<String> complete(String prompt);
}
