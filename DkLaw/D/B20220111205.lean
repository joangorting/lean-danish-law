import DkLaw.Basic

namespace DkLaw.D.B20220111205
open DkLaw

def law : Law :=
  ⟨"B20220111205", "/eli/lta/2022/1112", "BEKH",
   "Bekendtgørelse om adgangen til besøg til indsatte i kriminalforsorgens institutioner (besøgsbekendtgørelsen)", "Besøgsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 3", "10", 2⟩, ⟨"§ 13", "10", 2⟩, ⟨"§ 13", "10", 3⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "4", 1⟩, ⟨"§ 15", "6", 0⟩, ⟨"§ 15", "7", 1⟩, ⟨"§ 15", "7", 3⟩, ⟨"§ 15", "8", 2⟩, ⟨"§ 15", "9", 2⟩, ⟨"§ 15", "10", 1⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 15", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220111205
