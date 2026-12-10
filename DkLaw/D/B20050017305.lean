import DkLaw.Basic

namespace DkLaw.D.B20050017305
open DkLaw

def law : Law :=
  ⟨"B20050017305", "/eli/lta/2005/173", "BEKH",
   "Bekendtgørelse for Grønland om information til forsikringstageren i tilfælde hvor en skadesforsikringsaftale tilbydes i henhold til reglerne om fri etableringsret og fri udveksling af tjenesteydelser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050017305
