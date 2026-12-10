import DkLaw.Basic

namespace DkLaw.D.B20170080305
open DkLaw

def law : Law :=
  ⟨"B20170080305", "/eli/lta/2017/803", "BEKH",
   "Bekendtgørelse om sikring af visse stoffer der kan anvendes i forbindelse med biologiske anslag rettet mod dyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "5", 2⟩, ⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 3", "5", 1⟩, ⟨"§ 4, stk. 3", "6", 0⟩, ⟨"§ 4, stk. 3", "13", 0⟩, ⟨"§ 4, stk. 3", "15", 0⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 4, stk. 6", "4", 4⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 3⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 2", "8", 2⟩, ⟨"§ 6, stk. 2", "8", 3⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 11", "10", 3⟩, ⟨"§ 12", "4", 1⟩, ⟨"§ 15, stk. 1", "4", 2⟩, ⟨"§ 15, stk. 1", "4", 3⟩, ⟨"§ 15, stk. 2", "12", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 1", "5", 2⟩, ⟨"§ 21, stk. 1", "6", 3⟩, ⟨"§ 21, stk. 1", "8", 1⟩, ⟨"§ 21, stk. 1", "8", 4⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "15", 3⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 1", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170080305
