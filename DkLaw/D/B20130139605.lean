import DkLaw.Basic

namespace DkLaw.D.B20130139605
open DkLaw

def law : Law :=
  ⟨"B20130139605", "/eli/lta/2013/1396", "BEKH",
   "Bekendtgørelse om offshoredykkeroperationer og offshoredykkermateriel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 9, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 4⟩, ⟨"§ 3, stk. 2", "3", 5⟩, ⟨"§ 3, stk. 2", "3", 6⟩, ⟨"§ 3, stk. 2", "3", 7⟩, ⟨"§ 3, stk. 2", "3", 8⟩, ⟨"§ 3, stk. 2", "3", 9⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 3", "3", 4⟩, ⟨"§ 4, stk. 4", "3", 5⟩, ⟨"§ 4, stk. 5", "3", 6⟩, ⟨"§ 4, stk. 6", "3", 7⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 3", "2", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "9", 2⟩, ⟨"§ 15, stk. 1", "9", 3⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 1", "10", 2⟩, ⟨"§ 15, stk. 1", "10", 3⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "13", 3⟩, ⟨"§ 15, stk. 3", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130139605
