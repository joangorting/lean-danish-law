import DkLaw.Basic

namespace DkLaw.D.B19940063405
open DkLaw

def law : Law :=
  ⟨"B19940063405", "/eli/lta/1994/634", "BEKH",
   "Bekendtgørelse om gratis vaccination mod visse smitsomme sygdomme m.v. på Færøerne", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940063405
