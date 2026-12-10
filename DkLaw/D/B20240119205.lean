import DkLaw.Basic

namespace DkLaw.D.B20240119205
open DkLaw

def law : Law :=
  ⟨"B20240119205", "/eli/lta/2024/1192", "BEKH",
   "Bekendtgørelse om arbejdstid for selvstændige vognmænd, der udfører mobile vejtransportaktiviteter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6, stk. 1", "3", 4⟩, ⟨"§ 6, stk. 1", "3", 5⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 5", "118 a", 5⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 5", "§ 118 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240119205
