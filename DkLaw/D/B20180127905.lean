import DkLaw.Basic

namespace DkLaw.D.B20180127905
open DkLaw

def law : Law :=
  ⟨"B20180127905", "/eli/lta/2018/1279", "BEKH",
   "Bekendtgørelse om størrelsen pr. 1. januar 2019 af bidrag til Lønmodtagernes Garantifond til dækning af fondens udgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180127905
