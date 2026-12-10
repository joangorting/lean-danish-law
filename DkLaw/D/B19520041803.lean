import DkLaw.Basic

namespace DkLaw.D.B19520041803
open DkLaw

def law : Law :=
  ⟨"B19520041803", "/eli/lta/1952/418", "ANDH",
   "Kongelig anordning om pastvang", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19520041803
