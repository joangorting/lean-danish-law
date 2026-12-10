import DkLaw.Basic

namespace DkLaw.D.B20140123305
open DkLaw

def law : Law :=
  ⟨"B20140123305", "/eli/lta/2014/1233", "BEKH",
   "Bekendtgørelse om størrelsen pr. 1. januar 2015 af bidrag til Lønmodtagernes Garantifond til dækning af fondens udgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140123305
