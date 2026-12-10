import DkLaw.Basic

namespace DkLaw.D.B20150098105
open DkLaw

def law : Law :=
  ⟨"B20150098105", "/eli/lta/2015/981", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Konkurrence- og Forbrugerstyrelsens virksomhed i henhold til konkurrenceloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150098105
