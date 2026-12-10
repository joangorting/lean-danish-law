import DkLaw.Basic

namespace DkLaw.D.B20020948205
open DkLaw

def law : Law :=
  ⟨"B20020948205", "/eli/retsinfo/2002/9482", "BEKH",
   "Bestemmelser om indførelse af JAR-FCL 4(flyvemaskinistcertifikat, flyvemaskiner (BL 6-11, 1. udgave)", "BL 6-11, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020948205
