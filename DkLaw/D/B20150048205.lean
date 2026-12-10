import DkLaw.Basic

namespace DkLaw.D.B20150048205
open DkLaw

def law : Law :=
  ⟨"B20150048205", "/eli/lta/2015/482", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens gennemførelsesforordning om erstatning af bilag I-VII til Rådets forordning (EF) nr. 4/2009 om kompetence, lovvalg, anerkendelse og fuldbyrdelse af ret", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150048205
