import DkLaw.Basic

namespace DkLaw.D.B20180121505
open DkLaw

def law : Law :=
  ⟨"B20180121505", "/eli/lta/2018/1215", "BEKH",
   "Bekendtgørelse om lønpolitik og aflønning i Lønmodtagernes Dyrtidsfond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 7, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 7, stk. 2", "17", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "16", 0⟩, ⟨"§ 9, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "2", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 6", "10", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 17, stk. 3", "10", 1⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 7", "19", 5⟩, ⟨"§ 19, stk. 7", "19", 1⟩, ⟨"§ 21, stk. 1", "2", 1⟩, ⟨"§ 21, stk. 1", "5", 1⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "9", 2⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "17", 2⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 1", "19", 1⟩, ⟨"§ 21, stk. 1", "19", 5⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 2", "2", 0⟩, ⟨"§ 22, stk. 2", "5", 0⟩, ⟨"§ 22, stk. 3", "10", 0⟩, ⟨"§ 22, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180121505
