import DkLaw.Basic

namespace DkLaw.D.B19840052205
open DkLaw

def law : Law :=
  ⟨"B19840052205", "/eli/lta/1984/522", "BEKH",
   "Bekendtgørelse om korrektion af opgørelserne af apotekernes omsætning og overskud for årene 1980-84", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "15", 1⟩, ⟨"§ 4, stk. 1", "15", 2⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "15", 4⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 15", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 15", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 15", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19840052205
