import DkLaw.Basic

namespace DkLaw.D.B20030075105
open DkLaw

def law : Law :=
  ⟨"B20030075105", "/eli/lta/2003/751", "BEKH",
   "Bekendtgørelse om ikrafttræden for Grønland af bekendtgørelse om dykkermateriel", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030075105
