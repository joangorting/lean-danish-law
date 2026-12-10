import DkLaw.Basic

namespace DkLaw.D.B19900086305
open DkLaw

def law : Law :=
  ⟨"B19900086305", "/eli/lta/1990/863", "BEKH",
   "Bekendtgørelse for Færøerne om vederlag til stævningsmænd og til vidner i fogedforretninger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900086305
