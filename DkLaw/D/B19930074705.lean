import DkLaw.Basic

namespace DkLaw.D.B19930074705
open DkLaw

def law : Law :=
  ⟨"B19930074705", "/eli/lta/1993/747", "BEKH",
   "Bekendtgørelse for Færøerne om foranstaltninger mod smitsomme sygdomme", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930074705
