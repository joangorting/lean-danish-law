import DkLaw.Basic

namespace DkLaw.D.B20240161405
open DkLaw

def law : Law :=
  ⟨"B20240161405", "/eli/lta/2024/1614", "BEKH",
   "Bekendtgørelse om udsendelse af påmindelser med henblik på at forbedre tilslutningen til vaccinationsprogrammer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "10", 0⟩, ⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 2, stk. 3", "10", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 3", "2", 3⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 4", "2", 3⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240161405
