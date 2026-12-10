import DkLaw.Basic

namespace DkLaw.D.A20040077929
open DkLaw

def law : Law :=
  ⟨"A20040077929", "/eli/lta/2004/779", "LBKH",
   "Bekendtgørelse for Færøerne af lov om forebyggende foranstaltninger mod hvidvaskning af penge", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20040077929
