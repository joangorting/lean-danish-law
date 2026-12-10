import DkLaw.Basic

namespace DkLaw.D.B20260056905
open DkLaw

def law : Law :=
  ⟨"B20260056905", "/eli/lta/2026/569", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sikkerhedskrav til legetøj og produkter, som på grund af deres ydre fremtræden kan forveksles med levnedsmidler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260056905
