import DkLaw.Basic

namespace DkLaw.D.A20120043829
open DkLaw

def law : Law :=
  ⟨"A20120043829", "/eli/lta/2012/438", "LBKH",
   "Bekendtgørelse af lov om etnisk ligebehandling", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "3", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120043829
