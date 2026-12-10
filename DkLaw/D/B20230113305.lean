import DkLaw.Basic

namespace DkLaw.D.B20230113305
open DkLaw

def law : Law :=
  ⟨"B20230113305", "/eli/lta/2023/1133", "BEKH",
   "Bekendtgørelse om tilskud til marin viden vedrørende bæredygtig forvaltning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node (.node .leaf "18" ⟨"active", 6, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "8", 1⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 4", "6", 0⟩, ⟨"§ 15, stk. 4", "8", 0⟩, ⟨"§ 15, stk. 6", "20", 1⟩, ⟨"§ 16, stk. 3", "20", 1⟩, ⟨"§ 17, stk. 3", "6", 0⟩, ⟨"§ 17, stk. 3", "8", 0⟩, ⟨"§ 17, stk. 6", "20", 1⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 21, stk. 2", "44", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 21, stk. 2", "§ 44", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230113305
