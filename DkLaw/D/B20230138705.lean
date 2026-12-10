import DkLaw.Basic

namespace DkLaw.D.B20230138705
open DkLaw

def law : Law :=
  ⟨"B20230138705", "/eli/lta/2023/1387", "BEKH",
   "Bekendtgørelse om kontrol og administrative sanktioner for visse tilskudsordninger under Den Europæiske Unions fælles landbrugspolitik", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "18", 0⟩, ⟨"§ 6, stk. 2", "20", 0⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 3", "19", 0⟩, ⟨"§ 6, stk. 4", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 5", "1", 0⟩, ⟨"§ 7, stk. 6", "1", 0⟩, ⟨"§ 7, stk. 7", "1", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "20", 1⟩, ⟨"§ 9, stk. 3", "20", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "20", 0⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 1", "9", 3⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "20", 0⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 4", "1", 0⟩, ⟨"§ 18", "1", 0⟩, ⟨"§ 19, stk. 1", "1", 0⟩, ⟨"§ 19, stk. 2", "1", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 4", "1", 0⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 6", "1", 0⟩, ⟨"§ 19, stk. 6", "19", 5⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 21", "1", 0⟩, ⟨"§ 21", "18", 0⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 21", "7", 0⟩, ⟨"§ 21", "11", 0⟩, ⟨"§ 21", "8", 0⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 23, stk. 1", "1", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 1", "3", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 25, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230138705
