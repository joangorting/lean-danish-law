import DkLaw.Basic

namespace DkLaw.D.B20221039505
open DkLaw

def law : Law :=
  ⟨"B20221039505", "/eli/retsinfo/2022/10395", "BEKH",
   "BL 6-65 Bestemmelser om nationale certifikatrettigheder, der ikke er omfattet af forordning (EU) No 1321/2014, Part-66, AML 5. udgave af 19. august 2022", "BL 6-65, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20221039505
