import DkLaw.Basic

namespace DkLaw.D.B20130158705
open DkLaw

def law : Law :=
  ⟨"B20130158705", "/eli/lta/2013/1587", "BEKH",
   "Bekendtgørelse om undtagelse fra journaliseringspligten i sager om politiets videregivelse af oplysninger og udstedelse af straffeattester, børneattester samt fuldstændige udskrifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130158705
