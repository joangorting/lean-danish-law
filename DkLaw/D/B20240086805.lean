import DkLaw.Basic

namespace DkLaw.D.B20240086805
open DkLaw

def law : Law :=
  ⟨"B20240086805", "/eli/lta/2024/868", "BEKH",
   "Bekendtgørelse om delegation af ældreministerens beføjelser om frivilligkorps for velfærdsteknologi", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240086805
