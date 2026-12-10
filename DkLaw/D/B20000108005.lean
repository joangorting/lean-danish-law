import DkLaw.Basic

namespace DkLaw.D.B20000108005
open DkLaw

def law : Law :=
  ⟨"B20000108005", "/eli/lta/2000/1080", "BEKH",
   "Bekendtgørelse om vilkår for betjening af radioanlæg i maritime radiotjenester på Færøerne (udstedelse og regelfastsættelse for certifikater)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000108005
