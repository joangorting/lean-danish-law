import DkLaw.Basic

namespace DkLaw.D.B18450900103
open DkLaw

def law : Law :=
  ⟨"B18450900103", "/eli/retsinfo/1845/9001", "ANDH",
   "Kgl. Resolution af 12. December 1845", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18450900103
