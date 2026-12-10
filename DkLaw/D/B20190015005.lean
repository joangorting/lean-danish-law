import DkLaw.Basic

namespace DkLaw.D.B20190015005
open DkLaw

def law : Law :=
  ⟨"B20190015005", "/eli/lta/2019/150", "BEKH",
   "Bekendtgørelse om krav til a-kassernes kontrol og administration", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 12", "3", 2⟩, ⟨"§ 13, stk. 1", "3", 2⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 5", "21", 0⟩, ⟨"§ 18, stk. 6", "21", 0⟩, ⟨"§ 19, stk. 3", "11", 0⟩, ⟨"§ 21, stk. 1", "91", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 21, stk. 1", "§ 91", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190015005
