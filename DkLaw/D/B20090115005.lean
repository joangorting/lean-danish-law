import DkLaw.Basic

namespace DkLaw.D.B20090115005
open DkLaw

def law : Law :=
  ⟨"B20090115005", "/eli/lta/2009/1150", "BEKH",
   "Bekendtgørelse om den administrative behandling af sager om benådning m.v. (benådningsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6", 0⟩, ⟨"§ 1", "20", 0⟩, ⟨"§ 2", "21", 0⟩, ⟨"§ 3, stk. 2", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 14", "3", 4⟩, ⟨"§ 16, stk. 1", "19", 0⟩, ⟨"§ 17, stk. 3", "17", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090115005
