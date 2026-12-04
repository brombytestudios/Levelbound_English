// Levelbound English: PoV Levelbound 1.1.4 (Dorn) schreibt in seiner Level-Anzeige neben dem PoV-Panel fest
// portugiesische Beschriftungen ("Nível: " und "\nNível de ofício: ", PoVLevelbound.Plugin.UpdateLevelDisplay),
// unabhaengig von der Spielsprache. Eine Config dafuer gibt es nicht.
// Fix: Transpiler auf UpdateLevelDisplay ersetzt genau diese beiden Zeichenketten durch PoVs eigene englische Begriffe
// ("Level: ", "Craft level: "). Levelbound selbst bleibt unveraendert. Nur fuer Spieler; ohne Levelbound tut das Plugin
// nichts. Gebaut mit csc (.NET Framework 4, C# 5): Tools\LevelboundEnglish\Build-LevelboundEnglish.ps1
using System;
using System.Collections.Generic;
using System.Reflection;
using System.Reflection.Emit;
using BepInEx;
using BepInEx.Configuration;
using BepInEx.Logging;
using HarmonyLib;

namespace Senfdeckel.LevelboundEnglish
{
    [BepInPlugin(PluginGuid, PluginName, PluginVersion)]
    [BepInDependency(LevelboundGuid, BepInDependency.DependencyFlags.SoftDependency)]
    public class LevelboundEnglishPlugin : BaseUnityPlugin
    {
        public const string PluginGuid = "senfdeckel.levelboundenglish";
        public const string PluginName = "Levelbound English";
        public const string PluginVersion = "1.0.0";
        const string LevelboundGuid = "Dorn.PoVLevelbound";

        static ManualLogSource log;
        static ConfigEntry<string> cfgLevel, cfgCraft;
        static int replaced;

        void Awake()
        {
            log = Logger;
            cfgLevel = Config.Bind("Labels", "Level", "Level: ", "Beschriftung vor der Charakterstufe (statt \"Nível: \").");
            cfgCraft = Config.Bind("Labels", "Craft level", "Craft level: ", "Beschriftung vor der Handwerksstufe (statt \"Nível de ofício: \").");

            Type t = AccessTools.TypeByName("PoVLevelbound.Plugin");
            if (t == null) { Logger.LogInfo("PoV Levelbound ist nicht geladen, nichts zu tun."); return; }
            MethodInfo m = AccessTools.Method(t, "UpdateLevelDisplay");
            if (m == null) { Logger.LogWarning("PoV Levelbound hat sich geaendert (UpdateLevelDisplay fehlt). Beschriftung bleibt."); return; }
            new Harmony(PluginGuid).Patch(m, null, null, new HarmonyMethod(typeof(LevelboundEnglishPlugin), "Transpiler"));
            if (replaced == 2) Logger.LogInfo("Aktiv: Levelbound-Anzeige zeigt \"" + cfgLevel.Value.Trim() + "\" und \"" + cfgCraft.Value.Trim() + "\".");
            else Logger.LogWarning("Nur " + replaced + " von 2 Beschriftungen gefunden (anderes Levelbound?).");
        }

        static IEnumerable<CodeInstruction> Transpiler(IEnumerable<CodeInstruction> code)
        {
            replaced = 0;
            foreach (CodeInstruction ci in code)
            {
                if (ci.opcode == OpCodes.Ldstr)
                {
                    string s = ci.operand as string;
                    if (s == "Nível: ") { ci.operand = cfgLevel.Value; replaced++; }
                    else if (s == "\nNível de ofício: ") { ci.operand = "\n" + cfgCraft.Value; replaced++; }
                }
                yield return ci;
            }
        }
    }
}
