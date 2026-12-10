import DkLaw.Basic

namespace DkLaw.D.B19290016505
open DkLaw

def law : Law :=
  ⟨"B19290016505", "/eli/lta/1929/165", "BEKH",
   "Bekendtgørelse om Fredning af Forstranden udfor den nordlige Del af Frejlev Bøget.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19290016505
