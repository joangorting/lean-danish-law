import DkLaw.Basic

namespace DkLaw.D.B20030006305
open DkLaw

def law : Law :=
  ⟨"B20030006305", "/eli/lta/2003/63", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om driftstabserstatning ved aflivning af høns i forbindelse med bekæmpelse af salmonella", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030006305
