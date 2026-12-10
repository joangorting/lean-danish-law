import DkLaw.Basic

namespace DkLaw.D.B20210127705
open DkLaw

def law : Law :=
  ⟨"B20210127705", "/eli/lta/2021/1277", "BEKH",
   "Bekendtgørelse om det europæiske og det nordiske miljømærke", "Miljømærkebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "12", 0⟩, ⟨"§ 4, stk. 3", "5", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 9, stk. 6", "9", 2⟩, ⟨"§ 12, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 4", "3", 2⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 1", "14", 2⟩, ⟨"§ 20, stk. 1", "14", 3⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 2", "12", 6⟩, ⟨"§ 23, stk. 3", "12", 6⟩, ⟨"§ 23, stk. 4", "12", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210127705
