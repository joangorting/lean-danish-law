import DkLaw.Basic

namespace DkLaw.D.A20120010729
open DkLaw

def law : Law :=
  ⟨"A20120010729", "/eli/lta/2012/107", "LBKH",
   "Bekendtgørelse af lov om hemmelige patenter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "2 a" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2 a, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "2 a", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "16", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 11, stk. 1", "2 a", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120010729
