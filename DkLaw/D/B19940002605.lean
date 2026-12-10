import DkLaw.Basic

namespace DkLaw.D.B19940002605
open DkLaw

def law : Law :=
  ⟨"B19940002605", "/eli/lta/1994/26", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførselskontrol med fisk og fiskevarer landet af tredielandes fartøjer i Danmark", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940002605
