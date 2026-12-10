import DkLaw.Basic

namespace DkLaw.D.B20030079105
open DkLaw

def law : Law :=
  ⟨"B20030079105", "/eli/lta/2003/791", "BEKH",
   "Bekendtgørelse om afstandsregler under fiskeri med håndredskaber i Lillebælt", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030079105
