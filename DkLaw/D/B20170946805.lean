import DkLaw.Basic

namespace DkLaw.D.B20170946805
open DkLaw

def law : Law :=
  ⟨"B20170946805", "/eli/retsinfo/2017/9468", "BEKH",
   "BL 1-7 Bestemmelser for flyvehåndbøger for Bilag II luftfartøjer 2. udgave, 18. maj 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170946805
