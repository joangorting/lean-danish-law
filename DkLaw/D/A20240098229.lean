import DkLaw.Basic

namespace DkLaw.D.A20240098229
open DkLaw

def law : Law :=
  ⟨"A20240098229", "/eli/lta/2024/982", "LBKH",
   "Bekendtgørelse af lov om gennemførelse af dele af arbejdstidsdirektivet", "Arbejdstidsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "4 a" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4 b" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 1, stk. 3", "8", 1⟩, ⟨"§ 1, stk. 3", "8", 2⟩, ⟨"§ 1, stk. 3", "8", 3⟩, ⟨"§ 1, stk. 4", "2", 2⟩, ⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 6", "3", 0⟩, ⟨"§ 1, stk. 6", "4", 0⟩, ⟨"§ 1, stk. 6", "5", 0⟩, ⟨"§ 4", "4 a", 0⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 1⟩, ⟨"§ 4 a, stk. 4", "4 a", 1⟩, ⟨"§ 4 a, stk. 5", "4 a", 1⟩, ⟨"§ 4 a, stk. 5", "4 a", 2⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩, ⟨"§ 4 b, stk. 4", "4 a", 1⟩, ⟨"§ 4 b, stk. 5", "4 b", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240098229
