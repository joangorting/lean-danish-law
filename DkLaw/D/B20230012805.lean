import DkLaw.Basic

namespace DkLaw.D.B20230012805
open DkLaw

def law : Law :=
  ⟨"B20230012805", "/eli/lta/2023/128", "BEKH",
   "Bekendtgørelse om tilskud til biodiversitet og bæredygtighed for 2023", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "5", 5⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "7", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 1⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 1", "10", 1⟩, ⟨"§ 13, stk. 1", "10", 2⟩, ⟨"§ 13, stk. 1", "11", 4⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 2", "8", 3⟩, ⟨"§ 13, stk. 2", "9", 3⟩, ⟨"§ 13, stk. 2", "10", 3⟩, ⟨"§ 16, stk. 1", "17", 1⟩, ⟨"§ 16, stk. 2", "17", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230012805
