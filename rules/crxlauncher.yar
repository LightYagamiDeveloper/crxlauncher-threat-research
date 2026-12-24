rule ChromeExt_CRXLauncher_Dropper {
    meta:
        description = "Detects CRXLauncher MV3 Dropper and CEVM Emulator components"
        author = "Security Research Team"
        date = "2026-10-20"
        severity = "CRITICAL"
        extension_id = "kiilhncajadbgbmdbdcopdpnmdhlbdle"
        tlp = "CLEAR"

    strings:
        $s1 = "__crxlauncher_window_communication" ascii wide
        $s2 = "__crxlauncher_runtime_message__" ascii wide
        $s3 = "pre_cl_loglevel__v3" ascii wide
        
        $s4 = "window.trustedTypes?.createPolicy(\"default\"" ascii wide
        
        $s5 = "main: get sandbox content script" ascii wide
        $s6 = "main: get sandbox data" ascii wide
        
        $s7 = "G-Z14126F651" ascii wide
        $s8 = "<GA4_API_SECRET>" ascii wide

        $s9 = "new Function(a.js)()" ascii wide

    condition:
        3 of ($s*) or all of ($s1, $s2, $s4) or all of ($s7, $s8)
}
