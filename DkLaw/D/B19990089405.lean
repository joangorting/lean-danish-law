import DkLaw.Basic

namespace DkLaw.D.B19990089405
open DkLaw

def law : Law :=
  ⟨"B19990089405", "/eli/lta/1999/894", "BEKH",
   "Bekendtgørelse for Færøerne om begravelse og ligbrænding", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990089405
