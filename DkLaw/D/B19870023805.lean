import DkLaw.Basic

namespace DkLaw.D.B19870023805
open DkLaw

def law : Law :=
  ⟨"B19870023805", "/eli/lta/1987/238", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 3 for Sønderjyllands Amtskommune om iværksættelse og finansiering af erhvervspolitiske initiativer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870023805
