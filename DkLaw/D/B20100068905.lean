import DkLaw.Basic

namespace DkLaw.D.B20100068905
open DkLaw

def law : Law :=
  ⟨"B20100068905", "/eli/lta/2010/689", "BEKH",
   "Bekendtgørelse om uddannelse til lokomotivfører", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 2, stk. 4", "4", 1⟩, ⟨"§ 2, stk. 4", "8", 0⟩, ⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 1", "15", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 9, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 2", "15", 0⟩, ⟨"§ 9, stk. 2", "16", 0⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 4", "11", 7⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 12", "2", 4⟩, ⟨"§ 12", "9", 2⟩, ⟨"§ 13, stk. 1", "2", 2⟩, ⟨"§ 15, stk. 1", "16", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 5", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100068905
