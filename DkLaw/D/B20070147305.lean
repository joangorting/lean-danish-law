import DkLaw.Basic

namespace DkLaw.D.B20070147305
open DkLaw

def law : Law :=
  ⟨"B20070147305", "/eli/lta/2007/1473", "BEKH",
   "Bekendtgørelse om obligatorisk grunduddannelse som betingelse for at få beskikkelse som advokat", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "18", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 3", "18", 0⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 4", "19", 3⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 3", "5", 1⟩, ⟨"§ 14, stk. 3", "6", 3⟩, ⟨"§ 15, stk. 1", "3", 3⟩, ⟨"§ 16, stk. 1", "4", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "4", 3⟩, ⟨"§ 18, stk. 1", "3", 3⟩, ⟨"§ 18, stk. 1", "4", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 23", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070147305
