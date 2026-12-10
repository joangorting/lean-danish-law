import DkLaw.Basic

namespace DkLaw.D.B20090079605
open DkLaw

def law : Law :=
  ⟨"B20090079605", "/eli/lta/2009/796", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om uddannelse af kordegne m.fl.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090079605
