import DkLaw.Basic

namespace DkLaw.D.B20210218505
open DkLaw

def law : Law :=
  ⟨"B20210218505", "/eli/lta/2021/2185", "BEKH",
   "Bekendtgørelse om erhvervsrettet konstabeluddannelse for kamptropperne i Hæren", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "8", 1⟩, ⟨"§ 2, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 4", "7", 4⟩, ⟨"§ 4, stk. 2", "6", 3⟩, ⟨"§ 5, stk. 2", "2", 4⟩, ⟨"§ 5, stk. 3", "8", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210218505
