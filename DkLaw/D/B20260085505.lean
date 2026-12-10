import DkLaw.Basic

namespace DkLaw.D.B20260085505
open DkLaw

def law : Law :=
  ⟨"B20260085505", "/eli/lta/2026/855", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens gennemførelsesforordning om erstatning af bilag X til Rådets forordning (EF) nr. 4/2009 om kompetence, lovvalg, anerkendelse og fuldbyrdelse af retsafg", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260085505
