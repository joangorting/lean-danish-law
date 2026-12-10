import DkLaw.Basic

namespace DkLaw.D.B20080987605
open DkLaw

def law : Law :=
  ⟨"B20080987605", "/eli/retsinfo/2008/9876", "BEKH",
   "Bestemmelser om flyvning med flyvemaskine, der ikke opereres i henhold til bestemmelser for erhvervsmæssig lufttransport (BL 5-61, 1. udgave)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080987605
