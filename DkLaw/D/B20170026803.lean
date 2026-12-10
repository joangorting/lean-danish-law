import DkLaw.Basic

namespace DkLaw.D.B20170026803
open DkLaw

def law : Law :=
  ⟨"B20170026803", "/eli/lta/2017/268", "ANDH",
   "Anordning om udmøntning af erindringsmønt i anledning af regentparrets guldbryllup", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170026803
