import DkLaw.Basic

namespace DkLaw.D.B20140066805
open DkLaw

def law : Law :=
  ⟨"B20140066805", "/eli/lta/2014/668", "BEKH",
   "Bekendtgørelse om andelsklasser i danske UCITS", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 3⟩, ⟨"§ 1, stk. 2", "5", 10⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 8", "3", 3⟩, ⟨"§ 8", "4", 2⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 8", "5", 2⟩, ⟨"§ 8", "5", 3⟩, ⟨"§ 8", "5", 4⟩, ⟨"§ 8", "5", 6⟩, ⟨"§ 8", "5", 7⟩, ⟨"§ 8", "5", 8⟩, ⟨"§ 8", "5", 9⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140066805
