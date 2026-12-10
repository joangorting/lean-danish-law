import DkLaw.Basic

namespace DkLaw.D.B19880028105
open DkLaw

def law : Law :=
  ⟨"B19880028105", "/eli/lta/1988/281", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 2 for Tinglev Kommune om kommunal finansiering af iværksætterhuse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880028105
