import DkLaw.Basic

namespace DkLaw.D.B19660013305
open DkLaw

def law : Law :=
  ⟨"B19660013305", "/eli/lta/1966/133", "BEKH",
   "Bekendtgørelse om fastsættelse af erstatning for skader, forvoldt ved forarbejder til ekspropriationsanlæg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19660013305
