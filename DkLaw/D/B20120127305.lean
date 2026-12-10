import DkLaw.Basic

namespace DkLaw.D.B20120127305
open DkLaw

def law : Law :=
  ⟨"B20120127305", "/eli/lta/2012/1273", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og regioner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120127305
