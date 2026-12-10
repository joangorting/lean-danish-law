import DkLaw.Basic

namespace DkLaw.D.B19930099405
open DkLaw

def law : Law :=
  ⟨"B19930099405", "/eli/lta/1993/994", "BEKH",
   "Bekendtgørelse for Færøerne om opløsning af erhvervsdrivende fonde (likvidation, konkurs, tvangsopløsning og fusion)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930099405
