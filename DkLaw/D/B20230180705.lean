import DkLaw.Basic

namespace DkLaw.D.B20230180705
open DkLaw

def law : Law :=
  ⟨"B20230180705", "/eli/lta/2023/1807", "BEKH",
   "Bekendtgørelse om godtgørelse og tilskud ved deltagelse i erhvervsrettet voksen- og efteruddannelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 1⟩, ⟨"§ 1, stk. 1", "5", 2⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 2", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 12, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 2", "12", 2⟩, ⟨"§ 13, stk. 2", "12", 1⟩, ⟨"§ 14", "12", 1⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 15", "12", 2⟩, ⟨"§ 15", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230180705
