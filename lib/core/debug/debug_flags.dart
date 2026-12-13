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
