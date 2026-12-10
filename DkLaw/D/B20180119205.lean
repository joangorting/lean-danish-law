import DkLaw.Basic

namespace DkLaw.D.B20180119205
open DkLaw

def law : Law :=
  ⟨"B20180119205", "/eli/lta/2018/1192", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser om gratis influenzavaccination til visse persongrupper", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180119205
