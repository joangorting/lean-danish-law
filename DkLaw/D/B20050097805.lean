import DkLaw.Basic

namespace DkLaw.D.B20050097805
open DkLaw

def law : Law :=
  ⟨"B20050097805", "/eli/lta/2005/978", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fremgangsmåden ved Finansstyrelsens indeholdelse i løn m.v. efter lov om arbejdsløshedsforsikring m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050097805
