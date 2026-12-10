import DkLaw.Basic

namespace DkLaw.D.B20220124305
open DkLaw

def law : Law :=
  ⟨"B20220124305", "/eli/lta/2022/1243", "BEKH",
   "Bekendtgørelse om Det Centrale Virksomhedsregister og data.virk.dk", "CVR-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 9, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 5⟩, ⟨"§ 2, stk. 4", "6", 0⟩, ⟨"§ 2, stk. 5", "8", 0⟩, ⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 2", "3", 3⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 6, stk. 8", "6", 1⟩, ⟨"§ 6, stk. 8", "6", 2⟩, ⟨"§ 6, stk. 8", "6", 3⟩, ⟨"§ 6, stk. 8", "6", 5⟩, ⟨"§ 6, stk. 8", "6", 7⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 7", "8", 4⟩, ⟨"§ 8, stk. 8", "8", 4⟩, ⟨"§ 8, stk. 9", "8", 1⟩, ⟨"§ 8, stk. 9", "8", 2⟩, ⟨"§ 8, stk. 9", "8", 3⟩, ⟨"§ 8, stk. 9", "8", 4⟩, ⟨"§ 8, stk. 9", "8", 6⟩, ⟨"§ 8, stk. 9", "8", 8⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "8", 8⟩, ⟨"§ 10, stk. 1", "8", 9⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 2", "16", 0⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 1", "16", 2⟩, ⟨"§ 18, stk. 1", "16", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220124305
