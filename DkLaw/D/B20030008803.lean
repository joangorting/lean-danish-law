import DkLaw.Basic

namespace DkLaw.D.B20030008803
open DkLaw

def law : Law :=
  ⟨"B20030008803", "/eli/lta/2003/88", "ANDH",
   "Anordning om ophævelse af anordning om visse forholdsregler mod Etiopien og Eritrea", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030008803
