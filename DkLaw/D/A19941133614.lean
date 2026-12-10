import DkLaw.Basic

namespace DkLaw.D.A19941133614
open DkLaw

def law : Law :=
  ⟨"A19941133614", "/eli/retsinfo/1994/11336", "DSKH",
   "Datasammenskrivning af Kong Christian Den Femtis Danske Lov (* 1) (* 2)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19941133614
