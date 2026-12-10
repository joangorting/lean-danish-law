import DkLaw.Basic

namespace DkLaw.D.B20020073305
open DkLaw

def law : Law :=
  ⟨"B20020073305", "/eli/lta/2002/733", "BEKH",
   "Bekendtgørelse for Færøerne om indberetning af handler med værdipapirer, der er noteret på en fondsbørs m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020073305
