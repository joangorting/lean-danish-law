import DkLaw.Basic

namespace DkLaw.D.B19730014305
open DkLaw

def law : Law :=
  ⟨"B19730014305", "/eli/lta/1973/143", "BEKH",
   "Bekendtgørelse om straf for færdselsforseelser begået i Spanien. (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730014305
