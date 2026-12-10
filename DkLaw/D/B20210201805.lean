import DkLaw.Basic

namespace DkLaw.D.B20210201805
open DkLaw

def law : Law :=
  ⟨"B20210201805", "/eli/lta/2021/2018", "BEKH",
   "Bekendtgørelse om afviklingsplanlægning og afviklingsberedskab", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 7, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "243 a", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 3", "1", 1⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "243 a", 0⟩, ⟨"§ 10, stk. 4", "1", 1⟩, ⟨"§ 11, stk. 3", "1", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 5", "1", 1⟩, ⟨"§ 13, stk. 6", "1", 1⟩, ⟨"§ 13, stk. 6", "6", 0⟩, ⟨"§ 13, stk. 7", "13", 6⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "5", 1⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 3⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "8", 2⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 1", "10", 2⟩, ⟨"§ 14, stk. 1", "11", 1⟩, ⟨"§ 14, stk. 1", "11", 2⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 14, stk. 1", "13", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 243 a", "missing_para"⟩, ⟨"§ 10, stk. 3", "§ 243 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210201805
