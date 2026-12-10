import DkLaw.Basic

namespace DkLaw.D.B19890087105
open DkLaw

def law : Law :=
  ⟨"B19890087105", "/eli/lta/1989/871", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 1 for Aakirkeby Kommune om erhvervspolitiske initiativer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890087105
