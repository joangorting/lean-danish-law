import DkLaw.Basic

namespace DkLaw.D.B20180144905
open DkLaw

def law : Law :=
  ⟨"B20180144905", "/eli/lta/2018/1449", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og regioner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180144905
