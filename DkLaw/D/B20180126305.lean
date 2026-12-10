import DkLaw.Basic

namespace DkLaw.D.B20180126305
open DkLaw

def law : Law :=
  ⟨"B20180126305", "/eli/lta/2018/1263", "BEKH",
   "Bekendtgørelse om opgørelse af formue til beregning af individuel boligstøtte", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 3", "1", 3⟩, ⟨"§ 3, stk. 3", "7", 1⟩, ⟨"§ 3, stk. 4", "1", 1⟩, ⟨"§ 3, stk. 4", "1", 2⟩, ⟨"§ 3, stk. 4", "1", 3⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 1", "5", 4⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "1", 2⟩, ⟨"§ 5, stk. 4", "1", 3⟩, ⟨"§ 5, stk. 4", "8", 0⟩, ⟨"§ 5, stk. 5", "1", 1⟩, ⟨"§ 5, stk. 5", "1", 2⟩, ⟨"§ 5, stk. 5", "1", 3⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "5", 4⟩, ⟨"§ 7", "1", 2⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 8, stk. 1", "43", 1⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 1", "1", 3⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 2", "1", 3⟩, ⟨"§ 8, stk. 3", "1", 3⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 1", "§ 43", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180126305
