import DkLaw.Basic

namespace DkLaw.D.B19870068505
open DkLaw

def law : Law :=
  ⟨"B19870068505", "/eli/lta/1987/685", "BEKH",
   "Bekendtgørelse om Lønmodtagernes Garantifond (Om fastsættelse af bidrag til fonden)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870068505
