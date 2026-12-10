import DkLaw.Basic

namespace DkLaw.D.B20220142705
open DkLaw

def law : Law :=
  ⟨"B20220142705", "/eli/lta/2022/1427", "BEKH",
   "Bekendtgørelse om likviditetslån mv. til energivirksomheder ved indefrysning af høje energiregninger for husstande, virksomheder mv.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 7, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7, stk. 2", "21", 0⟩, ⟨"§ 7, stk. 2", "1", 3⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 2", "21", 0⟩, ⟨"§ 10, stk. 2", "1", 3⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 15, stk. 6", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 2⟩, ⟨"§ 16, stk. 1", "15", 3⟩, ⟨"§ 16, stk. 1", "15", 4⟩, ⟨"§ 16, stk. 1", "15", 5⟩, ⟨"§ 16, stk. 1", "15", 6⟩, ⟨"§ 16, stk. 2", "15", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220142705
