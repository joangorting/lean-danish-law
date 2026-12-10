import DkLaw.Basic

namespace DkLaw.D.B19750004005
open DkLaw

def law : Law :=
  ⟨"B19750004005", "/eli/lta/1975/40", "BEKH",
   "Bekendtgørelse om fastsættelse af forretningsområdet for finansministeriet og ministeriet for skatter og afgifter.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19750004005
