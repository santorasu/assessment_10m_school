/// Deterministic failure switches for demos and manual QA.
///
/// The brief asks for no random errors: turning a switch on makes exactly
/// the next load/save fail once, then the flag consumes itself.
class DebugFlags {
  DebugFlags({
    this.failNextLoad = false,
    this.failNextSave = false,
    this.emptyResponse = false,
  });

  bool failNextLoad;
  bool failNextSave;
  bool emptyResponse;

  bool consumeFailNextLoad() {
    final value = failNextLoad;
    failNextLoad = false;
    return value;
  }

  bool consumeFailNextSave() {
    final value = failNextSave;
    failNextSave = false;
    return value;
  }
}
