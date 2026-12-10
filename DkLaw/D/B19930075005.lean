import DkLaw.Basic

namespace DkLaw.D.B19930075005
open DkLaw

def law : Law :=
  ⟨"B19930075005", "/eli/lta/1993/750", "BEKH",
   "Bekendtgørelse for Færøerne angående smitstof, der er farligt for menneskers sundhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930075005
