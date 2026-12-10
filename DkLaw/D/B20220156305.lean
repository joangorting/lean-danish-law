import DkLaw.Basic

namespace DkLaw.D.B20220156305
open DkLaw

def law : Law :=
  ⟨"B20220156305", "/eli/lta/2022/1563", "BEKH",
   "Bekendtgørelse for Grønland om detentionsanbringelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 2", "1", 4⟩, ⟨"§ 9, stk. 4", "15", 0⟩, ⟨"§ 10, stk. 3", "15", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 2", "15", 0⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "10", 3⟩, ⟨"§ 15, stk. 1", "1", 4⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 4", "14", 4⟩, ⟨"§ 19, stk. 2", "1", 2⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 19, stk. 2", "6", 0⟩, ⟨"§ 19, stk. 2", "10", 2⟩, ⟨"§ 19, stk. 2", "13", 0⟩, ⟨"§ 19, stk. 2", "14", 1⟩, ⟨"§ 19, stk. 2", "14", 2⟩, ⟨"§ 19, stk. 2", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220156305
