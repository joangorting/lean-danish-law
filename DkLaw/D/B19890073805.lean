import DkLaw.Basic

namespace DkLaw.D.B19890073805
open DkLaw

def law : Law :=
  ⟨"B19890073805", "/eli/lta/1989/738", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser og regulativ om tilvirkning og udførsel af bacon, om udførsel af dybfrosne levnedsmidler, der består af eller indeholder kød, slagteaffald eller kødvarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890073805
