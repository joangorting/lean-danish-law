import DkLaw.Basic

namespace DkLaw.D.B20260098705
open DkLaw

def law : Law :=
  ⟨"B20260098705", "/eli/lta/2026/987", "BEKH",
   "Bekendtgørelse om adgangen til at telefonere for indsatte, der udstår fængselsstraf eller forvaring i institutioner under Danmarks Fængsler (telefonbekendtgørelsen)", "Telefonbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "12", 0⟩, ⟨"§ 5, stk. 2", "6", 4⟩, ⟨"§ 6, stk. 1", "6", 4⟩, ⟨"§ 6, stk. 3", "6", 4⟩, ⟨"§ 6, stk. 6", "4", 0⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "4", 0⟩, ⟨"§ 14, stk. 1", "12", 1⟩, ⟨"§ 14, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 2", "12", 2⟩, ⟨"§ 14, stk. 2", "12", 3⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 16", "12", 1⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 20, stk. 4", "17", 0⟩, ⟨"§ 21", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260098705
