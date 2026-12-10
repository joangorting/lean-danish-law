import DkLaw.Basic

namespace DkLaw.D.B20140053505
open DkLaw

def law : Law :=
  ⟨"B20140053505", "/eli/lta/2014/535", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ikrafttræden af visse bestemmelser i lov om ændring af lov om finansiel virksomhed, lov om værdipapirhandel m.v., lov om betalingstjenester og elektron", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140053505
