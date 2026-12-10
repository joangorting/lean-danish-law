import DkLaw.Basic

namespace DkLaw.D.B19650045905
open DkLaw

def law : Law :=
  ⟨"B19650045905", "/eli/lta/1965/459", "BEKH",
   "Bekendtgørelse om fastsættelse af erstatning for skader, forvoldt ved jernbaners sneværnsforanstaltninger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19650045905
