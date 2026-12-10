import DkLaw.Basic

namespace DkLaw.D.B19980062305
open DkLaw

def law : Law :=
  ⟨"B19980062305", "/eli/lta/1998/623", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod adgang til patruljebåden »Søløven« med tilgrænsende vandområde ved Tunø Knob", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980062305
