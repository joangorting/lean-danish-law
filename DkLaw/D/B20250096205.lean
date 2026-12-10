import DkLaw.Basic

namespace DkLaw.D.B20250096205
open DkLaw

def law : Law :=
  ⟨"B20250096205", "/eli/lta/2025/962", "BEKH",
   "Bekendtgørelse om anbringelse og bestyrelse af myndiges båndlagte arv", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 4", "10", 2⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 4", "10", 1⟩, ⟨"§ 6, stk. 2", "12", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 2", "10", 1⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 3", "208", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "142", 2⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 31", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 3", "§ 208", "missing_para"⟩, ⟨"§ 12, stk. 1", "§ 142", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250096205
