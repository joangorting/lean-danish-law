import DkLaw.Basic

namespace DkLaw.D.B20030023905
open DkLaw

def law : Law :=
  ⟨"B20030023905", "/eli/lta/2003/239", "BEKH",
   "Bekendtgørelse for Færøerne om filialer af fondsmæglerselskaber med hjemsted i et land uden for Den Europæiske Union eller lande, som Fællesskabet har indgået aftale med", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030023905
