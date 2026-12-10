import DkLaw.Basic

namespace DkLaw.D.B20180991505
open DkLaw

def law : Law :=
  ⟨"B20180991505", "/eli/retsinfo/2018/9915", "BEKH",
   "BL 6-02 Bestemmelser for Færøerne og Grønland om flyveledercertifikater mv. (1. udgave af 31. oktober 2018)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180991505
