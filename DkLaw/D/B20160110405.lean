import DkLaw.Basic

namespace DkLaw.D.B20160110405
open DkLaw

def law : Law :=
  ⟨"B20160110405", "/eli/lta/2016/1104", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om kravene vedrørende information til forbrugeren om fravær eller reduceret forekomst af gluten i fødevarer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160110405
