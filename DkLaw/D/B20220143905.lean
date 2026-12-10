import DkLaw.Basic

namespace DkLaw.D.B20220143905
open DkLaw

def law : Law :=
  ⟨"B20220143905", "/eli/lta/2022/1439", "BEKH",
   "Bekendtgørelse om Fiskerikontrol (myndighed)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 8, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 6, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "12", 0⟩, ⟨"§ 4", "13", 0⟩, ⟨"§ 4", "14", 0⟩, ⟨"§ 6", "5", 2⟩, ⟨"§ 6", "5", 3⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 8, stk. 1", "13", 0⟩, ⟨"§ 8, stk. 1", "14", 0⟩, ⟨"§ 10", "1", 1⟩, ⟨"§ 10", "12", 5⟩, ⟨"§ 10", "12", 6⟩, ⟨"§ 12, stk. 2", "13", 1⟩, ⟨"§ 12, stk. 4", "7", 0⟩, ⟨"§ 12, stk. 7", "9", 4⟩, ⟨"§ 12, stk. 8", "14", 0⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 6", "14", 3⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "7", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 19, stk. 1", "14", 3⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 24, stk. 3", "24", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220143905
