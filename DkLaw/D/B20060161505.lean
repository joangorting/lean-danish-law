import DkLaw.Basic

namespace DkLaw.D.B20060161505
open DkLaw

def law : Law :=
  ⟨"B20060161505", "/eli/lta/2006/1615", "BEKH",
   "Bekendtgørelse om LetLøn", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 1, stk. 9", "1", 5⟩, ⟨"§ 1, stk. 9", "1", 8⟩, ⟨"§ 1, stk. 9", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 3", "1", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 4⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060161505
