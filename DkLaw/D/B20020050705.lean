import DkLaw.Basic

namespace DkLaw.D.B20020050705
open DkLaw

def law : Law :=
  ⟨"B20020050705", "/eli/lta/2002/507", "BEKH",
   "Bekendtgørelse om forskrifter for tinglysningssystemet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "1", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 19, stk. 2", "14", 0⟩, ⟨"§ 19, stk. 4", "15", 1⟩, ⟨"§ 19, stk. 4", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20020050705
