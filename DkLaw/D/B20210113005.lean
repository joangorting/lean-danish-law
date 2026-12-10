import DkLaw.Basic

namespace DkLaw.D.B20210113005
open DkLaw

def law : Law :=
  ⟨"B20210113005", "/eli/lta/2021/1130", "BEKH",
   "Bekendtgørelse om tilskud fra pulje til diger og anden kystbeskyttelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 1⟩, ⟨"§ 4", "15", 1⟩, ⟨"§ 4", "11", 1⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 6", "1", 1⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 2", "3", 2⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 1", "10", 3⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 1", "10", 5⟩, ⟨"§ 10, stk. 1", "10", 6⟩, ⟨"§ 10, stk. 2", "1", 1⟩, ⟨"§ 10, stk. 3", "1", 1⟩, ⟨"§ 10, stk. 4", "1", 1⟩, ⟨"§ 10, stk. 5", "9", 1⟩, ⟨"§ 10, stk. 6", "1", 1⟩, ⟨"§ 11", "1", 1⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "9", 3⟩, ⟨"§ 12", "1", 1⟩, ⟨"§ 12", "17", 2⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14", "1", 1⟩, ⟨"§ 16, stk. 1", "9", 1⟩, ⟨"§ 16, stk. 2", "1", 1⟩, ⟨"§ 16, stk. 2", "10", 2⟩, ⟨"§ 16, stk. 2", "10", 3⟩, ⟨"§ 16, stk. 2", "10", 4⟩, ⟨"§ 16, stk. 3", "12", 1⟩, ⟨"§ 17, stk. 1", "9", 1⟩, ⟨"§ 18", "15", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 19", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210113005
