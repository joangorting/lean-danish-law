import DkLaw.Basic

namespace DkLaw.D.B19890065005
open DkLaw

def law : Law :=
  ⟨"B19890065005", "/eli/lta/1989/650", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Visse museer)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890065005
