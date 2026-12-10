import DkLaw.Basic

namespace DkLaw.D.B20170947105
open DkLaw

def law : Law :=
  ⟨"B20170947105", "/eli/retsinfo/2017/9471", "BEKH",
   "BL 6-37 Bestemmelser om ophævelse af bestemmelser om certifikat som kabinebesætningsmedlem, CA-certifikat, herunder grunduddannelse Udgave 3, 1. juni 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170947105
