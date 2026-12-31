using GtPlus.Services;

if (args.Length != 1 || !Directory.Exists(args[0]))
    throw new ArgumentException("Pass the directory containing GTZIP samples.");

var samples = Directory.GetFiles(args[0], "*.gtzip", SearchOption.AllDirectories);
if (samples.Length == 0) throw new InvalidOperationException("No GTZIP samples found.");

var temp = Directory.CreateTempSubdirectory("gtzip-smoke-");
try
{
    var reader = new GtZipReader();
    var writer = new GtZipWriter();
    foreach (var sample in samples)
    {
        var (before, assets) = reader.Read(sample);
        var output = Path.Combine(temp.FullName, Path.GetFileName(sample));
        writer.Write(output, before, assets);
        var (after, savedAssets) = reader.Read(output);

        void Require(bool condition, string detail)
        {
            if (!condition) throw new InvalidDataException($"{sample}: {detail}");
        }

        Require(before.Width == after.Width && before.Height == after.Height, "canvas size changed");
        Require(before.Layers.Count == after.Layers.Count, "layer count changed");
        for (int i = 0; i < before.Layers.Count; i++)
        {
            var original = before.Layers[i].Elements.Select(e => e.GetType()).ToArray();
            var saved = after.Layers[i].Elements.Select(e => e.GetType()).ToArray();
            Require(original.SequenceEqual(saved), $"element types changed in layer {i}");
        }
        Require(assets.Blobs.Count == savedAssets.Blobs.Count, "asset count changed");
        foreach (var (key, bytes) in assets.Blobs)
            Require(savedAssets.Blobs.TryGetValue(key, out var saved) && bytes.SequenceEqual(saved),
                $"asset changed: {key}");
        Require(assets.Sequences.Count == savedAssets.Sequences.Count, "sequence count changed");
        foreach (var (key, frames) in assets.Sequences)
            Require(savedAssets.Sequences.TryGetValue(key, out var savedFrames) && frames.SequenceEqual(savedFrames),
                $"sequence changed: {key}");
        Require(before.Storyboards.Count == after.Storyboards.Count, "storyboard count changed");
        Console.WriteLine($"PASS {Path.GetFileName(sample)}");
    }
}
finally
{
    temp.Delete(recursive: true);
}
