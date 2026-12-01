import QtQuick
import Quickshell
import qs.Services

// Launcher plugin: type ":fr" in the DMS launcher (or press Mod+Shift+A).
// Enter copies the character, Shift+Enter pastes it.
Item {
    id: root

    property var pluginService: null
    property string trigger: ":fr"

    signal itemsChanged()

    // [char, AltGr route, Compose route, search keywords]
    readonly property var accents: [
        ["é", "AltGr+e", "' e", "e aigu acute"],
        ["è", "AltGr+` then e", "` e", "e grave"],
        ["à", "AltGr+` then a", "` a", "a grave"],
        ["ù", "AltGr+` then u", "` u", "u grave"],
        ["ê", "AltGr+6 then e", "^ e", "e circonflexe circumflex"],
        ["â", "AltGr+6 then a", "^ a", "a circonflexe circumflex"],
        ["î", "AltGr+6 then i", "^ i", "i circonflexe circumflex"],
        ["ô", "AltGr+6 then o", "^ o", "o circonflexe circumflex"],
        ["û", "AltGr+6 then u", "^ u", "u circonflexe circumflex"],
        ["ë", "AltGr+r", "\" e", "e trema diaeresis"],
        ["ï", "AltGr+j", "\" i", "i trema diaeresis"],
        ["ü", "AltGr+y", "\" u", "u trema diaeresis"],
        ["ç", "AltGr+,", ", c", "c cedille cedilla"],
        ["œ", "AltGr+x", "o e", "oe ligature"],
        ["æ", "AltGr+z", "a e", "ae ligature"],
        ["É", "AltGr+Shift+e", "' E", "E aigu majuscule capital"],
        ["È", "AltGr+` then Shift+e", "` E", "E grave majuscule capital"],
        ["À", "AltGr+` then Shift+a", "` A", "A grave majuscule capital"],
        ["Ê", "AltGr+6 then Shift+e", "^ E", "E circonflexe majuscule capital"],
        ["Ç", "AltGr+Shift+,", ", C", "C cedille majuscule capital"],
        ["Œ", "AltGr+Shift+x", "O E", "OE ligature majuscule capital"],
        ["«", "AltGr+[", "< <", "guillemet ouvrant quote"],
        ["»", "AltGr+]", "> >", "guillemet fermant quote"],
        ["’", "AltGr+0", "> '", "apostrophe typographique"],
        ["€", "AltGr+5", "c =", "euro"],
        ["°", "AltGr+Shift+;", "o o", "degre degree numero"]
    ]

    Component.onCompleted: {
        if (pluginService)
            trigger = pluginService.loadPluginData("frenchAccents", "trigger", ":fr");
    }

    function getItems(query) {
        const items = accents.map(a => ({
            name: a[0] + "    " + a[1],
            icon: "unicode:" + a[0],
            comment: "Compose (Right Ctrl): " + a[2] + "   ·   Enter copies, Shift+Enter pastes",
            action: "copy:" + a[0],
            categories: ["French Accents"],
            _keywords: a[0] + " " + a[3]
        }));
        if (!query || query.trim().length === 0)
            return items;
        const q = query.trim().toLowerCase();
        return items.filter(it => it._keywords.toLowerCase().includes(q) || it.name.toLowerCase().includes(q));
    }

    function executeItem(item) {
        const text = getPasteText(item);
        if (!text)
            return;
        Quickshell.execDetached(["dms", "cl", "copy", text]);
        if (typeof ToastService !== "undefined")
            ToastService.showInfo("French Accents", "Copied " + text);
    }

    function getPasteText(item) {
        if (!item || !item.action || !item.action.startsWith("copy:"))
            return null;
        return item.action.slice(5);
    }
}
