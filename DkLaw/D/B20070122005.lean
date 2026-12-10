import DkLaw.Basic

namespace DkLaw.D.B20070122005
open DkLaw

def law : Law :=
  ⟨"B20070122005", "/eli/lta/2007/1220", "BEKH",
   "Bekendtgørelse om jordkøbsnævn", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 7, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 1", "17", 3⟩, ⟨"§ 20, stk. 2", "17", 2⟩, ⟨"§ 20, stk. 2", "17", 3⟩, ⟨"§ 24, stk. 2", "16", 0⟩, ⟨"§ 24, stk. 2", "20", 1⟩, ⟨"§ 24, stk. 3", "1", 0⟩, ⟨"§ 24, stk. 3", "17", 2⟩, ⟨"§ 24, stk. 3", "17", 3⟩, ⟨"§ 24, stk. 3", "21", 3⟩, ⟨"§ 24, stk. 3", "25", 2⟩, ⟨"§ 24, stk. 3", "25", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 25, stk. 2", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070122005
