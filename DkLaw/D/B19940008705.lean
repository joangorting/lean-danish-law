import DkLaw.Basic

namespace DkLaw.D.B19940008705
open DkLaw

def law : Law :=
  ⟨"B19940008705", "/eli/lta/1994/87", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om klage over afgørelser inden for lov om ungdomsskoler, produktionsskoler og daghøjskoler samt lov om støtte til folkeoplysning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940008705
