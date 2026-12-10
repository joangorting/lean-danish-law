import DkLaw.Basic

namespace DkLaw.D.B20220074805
open DkLaw

def law : Law :=
  ⟨"B20220074805", "/eli/lta/2022/748", "BEKH",
   "Bekendtgørelse om beboerrepræsentation", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 2", "4", 4⟩, ⟨"§ 7, stk. 1", "4", 4⟩, ⟨"§ 7, stk. 2", "2", 2⟩, ⟨"§ 7, stk. 2", "2", 3⟩, ⟨"§ 7, stk. 2", "2", 4⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "2", 2⟩, ⟨"§ 8, stk. 2", "2", 3⟩, ⟨"§ 8, stk. 2", "2", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220074805
