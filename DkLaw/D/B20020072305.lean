import DkLaw.Basic

namespace DkLaw.D.B20020072305
open DkLaw

def law : Law :=
  ⟨"B20020072305", "/eli/lta/2002/723", "BEKH",
   "Bekendtgørelse for Færøerne om tidsfrister for at gøre retten til automatisk pant og betalingsforbehold gældende m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020072305
