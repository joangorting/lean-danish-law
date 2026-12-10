import DkLaw.Basic

namespace DkLaw.D.B20170941305
open DkLaw

def law : Law :=
  ⟨"B20170941305", "/eli/retsinfo/2017/9413", "BEKH",
   "BL 7-15 Bestemmelser om flyvning over særligt støjfølsomme naturområder i Danmark Udgave 2, 28. april 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170941305
