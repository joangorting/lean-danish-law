import DkLaw.Basic

namespace DkLaw.D.B20240118205
open DkLaw

def law : Law :=
  ⟨"B20240118205", "/eli/lta/2024/1182", "BEKH",
   "Bekendtgørelse om udstedelse af EU-nødpas", "EU-nødpasbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "5", 6⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "5", 3⟩, ⟨"§ 7", "5", 4⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 1", "11", 2⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 2", "11", 5⟩, ⟨"§ 15, stk. 2", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 15, stk. 2", "§ 11, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240118205
