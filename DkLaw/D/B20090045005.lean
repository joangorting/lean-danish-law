import DkLaw.Basic

namespace DkLaw.D.B20090045005
open DkLaw

def law : Law :=
  ⟨"B20090045005", "/eli/lta/2009/450", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om foranstaltninger mod smitsomme sygdomme hos husdyrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090045005
