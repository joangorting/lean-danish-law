import DkLaw.Basic

namespace DkLaw.D.B20180987805
open DkLaw

def law : Law :=
  ⟨"B20180987805", "/eli/retsinfo/2018/9878", "BEKH",
   "BL 9-25 Bestemmelser om servicemål for ventetider i sikkerhedskontrol (1. udgave af 23. oktober 2018)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180987805
