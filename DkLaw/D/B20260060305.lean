import DkLaw.Basic

namespace DkLaw.D.B20260060305
open DkLaw

def law : Law :=
  ⟨"B20260060305", "/eli/lta/2026/603", "BEKH",
   "Bekendtgørelse om arbejde med udvinding af mineralske materialer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "13", 0⟩, ⟨"§ 3, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "11", 2⟩, ⟨"§ 5", "12", 0⟩, ⟨"§ 5", "13", 0⟩, ⟨"§ 5", "17", 0⟩, ⟨"§ 5", "16", 1⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 1", "19", 0⟩, ⟨"§ 7, stk. 1", "21", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 12", "1", 1⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 2", "3", 0⟩, ⟨"§ 23, stk. 2", "9", 0⟩, ⟨"§ 23, stk. 2", "15", 0⟩, ⟨"§ 23, stk. 2", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 11, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260060305
