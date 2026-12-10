import DkLaw.Basic

namespace DkLaw.D.B20150064205
open DkLaw

def law : Law :=
  ⟨"B20150064205", "/eli/lta/2015/642", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om straffebestemmelser for overtrædelse af forordning om fødevareinformation til forbrugerne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150064205
