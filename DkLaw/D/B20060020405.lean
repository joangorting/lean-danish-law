import DkLaw.Basic

namespace DkLaw.D.B20060020405
open DkLaw

def law : Law :=
  ⟨"B20060020405", "/eli/lta/2006/204", "BEKH",
   "Bekendtgørelse for Færøerne om overtagelsestilbud samt om aktionærers oplysningsforpligtelser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060020405
