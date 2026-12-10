import DkLaw.Basic

namespace DkLaw.D.B20060113705
open DkLaw

def law : Law :=
  ⟨"B20060113705", "/eli/lta/2006/1137", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om information til forsikringstageren i tilfælde hvor en skadesforsikringsaftale tilbydes i henhold til reglerne om fri etableringsret og fri udveksling a", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060113705
