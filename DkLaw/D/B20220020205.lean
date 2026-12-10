import DkLaw.Basic

namespace DkLaw.D.B20220020205
open DkLaw

def law : Law :=
  ⟨"B20220020205", "/eli/lta/2022/202", "BEKH",
   "Bekendtgørelse om regnskaber m.v. for Udbetaling Danmark", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 3", "1", 3⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 2", "1", 3⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 6", "1", 3⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "7", 4⟩, ⟨"§ 8, stk. 4", "7", 4⟩, ⟨"§ 8, stk. 4", "1 a", 0⟩, ⟨"§ 8, stk. 6", "1", 3⟩, ⟨"§ 9", "5", 1⟩, ⟨"§ 10", "5", 1⟩, ⟨"§ 11", "5", 1⟩, ⟨"§ 12", "5", 1⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "2", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 4", "§ 1 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220020205
