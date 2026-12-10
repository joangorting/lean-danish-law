import DkLaw.Basic

namespace DkLaw.D.B20180104405
open DkLaw

def law : Law :=
  ⟨"B20180104405", "/eli/lta/2018/1044", "BEKH",
   "Bekendtgørelse om mærkning og registrering af hunde", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "14", 0⟩, ⟨"§ 3, stk. 2", "15", 0⟩, ⟨"§ 4, stk. 1", "12", 0⟩, ⟨"§ 4, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 3", "6", 0⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 20, stk. 1", "6", 1⟩, ⟨"§ 20, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "11", 3⟩, ⟨"§ 20, stk. 1", "12", 2⟩, ⟨"§ 20, stk. 1", "13", 3⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "17", 1⟩, ⟨"§ 20, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 1", "§ 11, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180104405
