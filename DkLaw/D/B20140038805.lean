import DkLaw.Basic

namespace DkLaw.D.B20140038805
open DkLaw

def law : Law :=
  ⟨"B20140038805", "/eli/lta/2014/388", "BEKH",
   "Bekendtgørelse for Grønland om veterinære grænsekontrolsteder og inspektionscentre", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 4", "2", 0⟩, ⟨"§ 8, stk. 4", "4", 0⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 1", "5", 3⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140038805
