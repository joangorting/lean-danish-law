import DkLaw.Basic

namespace DkLaw.D.B20180017905
open DkLaw

def law : Law :=
  ⟨"B20180017905", "/eli/lta/2018/179", "BEKH",
   "Bekendtgørelse om knive og blankvåben m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 1⟩, ⟨"§ 2, stk. 1", "14", 1⟩, ⟨"§ 2, stk. 1", "15", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 3", "2", 1⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "18", 0⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 1", "18", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 1", "18", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 2", "2", 2⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 2", "2", 2⟩, ⟨"§ 15, stk. 3", "2", 2⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 17, stk. 2", "2", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "2", 1⟩, ⟨"§ 19, stk. 3", "9", 0⟩, ⟨"§ 19, stk. 3", "10", 0⟩, ⟨"§ 19, stk. 3", "11", 0⟩, ⟨"§ 21, stk. 1", "6", 1⟩, ⟨"§ 21, stk. 1", "7", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "13", 1⟩, ⟨"§ 21, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 1", "17", 2⟩, ⟨"§ 21, stk. 3", "17", 3⟩, ⟨"§ 21, stk. 3", "17", 20⟩, ⟨"§ 21, stk. 3", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 21, stk. 3", "§ 17, stk. 20", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180017905
