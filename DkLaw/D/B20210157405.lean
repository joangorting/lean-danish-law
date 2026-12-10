import DkLaw.Basic

namespace DkLaw.D.B20210157405
open DkLaw

def law : Law :=
  ⟨"B20210157405", "/eli/lta/2021/1574", "BEKH",
   "Bekendtgørelse om foranstaltninger mod indførelse af alment farlige sygdomme i landet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 8, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "2", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "15", 2⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 17", "2", 2⟩, ⟨"§ 17", "3", 2⟩, ⟨"§ 17", "2", 1⟩, ⟨"§ 17", "3", 1⟩, ⟨"§ 17", "4", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 17", "8", 1⟩, ⟨"§ 17", "8", 2⟩, ⟨"§ 17", "10", 1⟩, ⟨"§ 17", "10", 5⟩, ⟨"§ 17", "10", 6⟩, ⟨"§ 17", "9", 1⟩, ⟨"§ 17", "9", 2⟩, ⟨"§ 17", "9", 3⟩, ⟨"§ 17", "10", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210157405
