import DkLaw.Basic

namespace DkLaw.D.B20090067905
open DkLaw

def law : Law :=
  ⟨"B20090067905", "/eli/lta/2009/679", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til overvågning af TSE hos får og geder slagtet på autoriseret slagteri i 2006", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090067905
