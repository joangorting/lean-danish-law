import DkLaw.Basic

namespace DkLaw.D.B20100046905
open DkLaw

def law : Law :=
  ⟨"B20100046905", "/eli/lta/2010/469", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100046905
