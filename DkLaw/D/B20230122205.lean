import DkLaw.Basic

namespace DkLaw.D.B20230122205
open DkLaw

def law : Law :=
  ⟨"B20230122205", "/eli/lta/2023/1222", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser efter lov om midlertidige foranstaltninger på børne- og undervisningsområdet og folkehøjskoleområdet og for den frie folkeoplysende virksomhed til ", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230122205
