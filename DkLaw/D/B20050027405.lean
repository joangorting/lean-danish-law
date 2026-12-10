import DkLaw.Basic

namespace DkLaw.D.B20050027405
open DkLaw

def law : Law :=
  ⟨"B20050027405", "/eli/lta/2005/274", "BEKH",
   "Bekendtgørelse for Grønland om filialer af kreditinstitutter, der er meddelt tilladelse i et land uden for Den Europæiske Union, som Fællesskabet ikke har indgået aftale med på det finansielle område,", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050027405
