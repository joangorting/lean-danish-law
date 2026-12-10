import DkLaw.Basic

namespace DkLaw.D.B20171015505
open DkLaw

def law : Law :=
  ⟨"B20171015505", "/eli/retsinfo/2017/10155", "BEKH",
   "BL 5-18 Bestemmelser om flyve- og hviletid for besætningsmedlemmer under erhvervsmæssig lufttransport Udgave 3, 15. november 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20171015505
