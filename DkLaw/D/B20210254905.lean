import DkLaw.Basic

namespace DkLaw.D.B20210254905
open DkLaw

def law : Law :=
  ⟨"B20210254905", "/eli/lta/2021/2549", "BEKH",
   "Bekendtgørelse om fordeling af forretningerne mellem statsadvokaterne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210254905
