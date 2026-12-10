import DkLaw.Basic

namespace DkLaw.D.B20210129505
open DkLaw

def law : Law :=
  ⟨"B20210129505", "/eli/lta/2021/1295", "BEKH",
   "Bekendtgørelse om anerkendelse af erhvervsmæssige kvalifikationer erhvervet i udlandet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 3", "5", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 4", "10", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "4", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "5", 2⟩, ⟨"§ 10, stk. 3", "6", 0⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 13, stk. 3", "14", 0⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "11", 2⟩, ⟨"§ 15", "11", 2⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 16, stk. 1", "1", 1⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 2", "2", 0⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 16, stk. 3", "2", 0⟩, ⟨"§ 16, stk. 3", "4", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18", "2", 0⟩, ⟨"§ 18", "4", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210129505
