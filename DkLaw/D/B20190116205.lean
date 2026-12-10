import DkLaw.Basic

namespace DkLaw.D.B20190116205
open DkLaw

def law : Law :=
  ⟨"B20190116205", "/eli/lta/2019/1162", "BEKH",
   "Bekendtgørelse om afgivelse af radiodækningsplaner og oplysninger om eksisterende antennepositioner", "Indberetningsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 8, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 8", "1", 4⟩, ⟨"§ 6, stk. 8", "6", 4⟩, ⟨"§ 7, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 3", "5", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 3", "§ 5, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190116205
