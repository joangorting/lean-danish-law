import DkLaw.Basic

namespace DkLaw.D.B20110019005
open DkLaw

def law : Law :=
  ⟨"B20110019005", "/eli/lta/2011/190", "BEKH",
   "Bekendtgørelse om teknisk forskrift om uddannelse, træning og certificering af officerer i højhastighedsfartøjer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 2", "8", 7⟩, ⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 3", "4", 5⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 1", "6", 3⟩, ⟨"§ 9, stk. 1", "6", 4⟩, ⟨"§ 9, stk. 1", "6", 5⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "8", 3⟩, ⟨"§ 10, stk. 3", "5", 0⟩, ⟨"§ 10, stk. 3", "6", 0⟩, ⟨"§ 10, stk. 4", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110019005
