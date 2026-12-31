using Avalonia.Input;

namespace GtPlus.Services;

public static class PlatformKeys
{
    public static KeyModifiers Primary => OperatingSystem.IsMacOS()
        ? KeyModifiers.Meta : KeyModifiers.Control;

    // Match the platform command key to the editor's shared command bindings.
    public static KeyModifiers NormalizeCommand(KeyModifiers modifiers) =>
        OperatingSystem.IsMacOS() && modifiers.HasFlag(KeyModifiers.Meta)
            ? (modifiers & ~KeyModifiers.Meta) | KeyModifiers.Control
            : modifiers;
}
