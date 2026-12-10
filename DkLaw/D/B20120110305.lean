import DkLaw.Basic

namespace DkLaw.D.B20120110305
open DkLaw

def law : Law :=
  ⟨"B20120110305", "/eli/lta/2012/1103", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om stoffer, der i specielt ernæringsmæssigt øjemed kan anvendes i fødevarer til særlig ernæring", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120110305
