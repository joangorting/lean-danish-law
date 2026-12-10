import DkLaw.Basic

namespace DkLaw.D.B20040971105
open DkLaw

def law : Law :=
  ⟨"B20040971105", "/eli/retsinfo/2004/9711", "BEKH",
   "Bekendtgørelse for Grønland om finansiel rapportering for kreditinstitutter og fondsmæglerselskaber m.fl.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040971105
