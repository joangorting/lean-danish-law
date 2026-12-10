import DkLaw.Basic

namespace DkLaw.D.A19200025830
open DkLaw

def law : Law :=
  ⟨"A19200025830", "/eli/lta/1920/258", "LOVH",
   "Lov om Indførelse af dansk Personret, Familieret og Arveret i de sønderjydske Landsdele.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19200025830
