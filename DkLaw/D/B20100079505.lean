import DkLaw.Basic

namespace DkLaw.D.B20100079505
open DkLaw

def law : Law :=
  ⟨"B20100079505", "/eli/lta/2010/795", "BEKH",
   "Lovtidende A 2010 indeholder ingen forskrift med nr. 795", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100079505
