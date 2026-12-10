import DkLaw.Basic

namespace DkLaw.D.B19910007503
open DkLaw

def law : Law :=
  ⟨"B19910007503", "/eli/lta/1991/75", "ANDH",
   "Anordning om, på hvem checks kan trækkes", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910007503
