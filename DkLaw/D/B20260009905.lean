import DkLaw.Basic

namespace DkLaw.D.B20260009905
open DkLaw

def law : Law :=
  ⟨"B20260009905", "/eli/lta/2026/99", "BEKH",
   "Bekendtgørelse om regnskabsaflæggelse, rapportering og revision vedrørende Børne- og Undervisningsministeriets puljemidler m.v.", "Puljebekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 2, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf))) "36" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "20", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 4", "18", 2⟩, ⟨"§ 5, stk. 2", "18", 2⟩, ⟨"§ 6, stk. 1", "18", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "16", 0⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 18, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "22", 0⟩, ⟨"§ 22, stk. 2", "18", 2⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 30", "32", 0⟩, ⟨"§ 30", "36", 0⟩, ⟨"§ 31", "24", 0⟩, ⟨"§ 32", "33", 0⟩, ⟨"§ 32", "36", 0⟩, ⟨"§ 37, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260009905
