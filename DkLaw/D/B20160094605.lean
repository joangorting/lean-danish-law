import DkLaw.Basic

namespace DkLaw.D.B20160094605
open DkLaw

def law : Law :=
  ⟨"B20160094605", "/eli/lta/2016/946", "BEKH",
   "Bekendtgørelse om tilvejebringelse af Natura 2000-skovplanlægning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 3⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 1", "7", 3⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 4", "12", 0⟩, ⟨"§ 10, stk. 4", "11", 6⟩, ⟨"§ 11, stk. 2", "12", 1⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 3", "10", 4⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 11, stk. 4", "10", 4⟩, ⟨"§ 11, stk. 5", "10", 4⟩, ⟨"§ 11, stk. 5", "12", 0⟩, ⟨"§ 11, stk. 7", "11", 5⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 12, stk. 1", "10", 4⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 15, stk. 1", "4", 4⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 2", "10", 0⟩, ⟨"§ 18, stk. 2", "4", 0⟩, ⟨"§ 18, stk. 2", "9", 0⟩, ⟨"§ 18, stk. 2", "11", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "10", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160094605
