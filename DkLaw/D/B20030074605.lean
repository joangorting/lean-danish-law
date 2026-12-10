import DkLaw.Basic

namespace DkLaw.D.B20030074605
open DkLaw

def law : Law :=
  ⟨"B20030074605", "/eli/lta/2003/746", "BEKH",
   "Bekendtgørelse om fravigelse af indfødsrets- og bopælskrav ved meddelelse af visse beskikkelser m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030074605
