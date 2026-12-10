import DkLaw.Basic

namespace DkLaw.D.B20080987005
open DkLaw

def law : Law :=
  ⟨"B20080987005", "/eli/retsinfo/2008/9870", "BEKH",
   "Bestemmelser om IFR-flyvning med flyvemaskine, der ikke opereres i henhold til bestemmelser for erhvervsmæssig lufttransport (BL 5-60, 2. udgave)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080987005
