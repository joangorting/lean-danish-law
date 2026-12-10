import DkLaw.Basic

namespace DkLaw.D.B20160156705
open DkLaw

def law : Law :=
  ⟨"B20160156705", "/eli/lta/2016/1567", "BEKH",
   "Bekendtgørelse om miljøgodkendelse og samtidig sagsbehandling af ferskvandsdambrug", "Dambrugsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "26", 0⟩, ⟨"§ 4, stk. 2", "26", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 8, stk. 1", "48", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "10", 2⟩, ⟨"§ 9, stk. 1", "10", 3⟩, ⟨"§ 9, stk. 1", "13", 3⟩, ⟨"§ 12", "10", 2⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 16, stk. 3", "26", 0⟩, ⟨"§ 18, stk. 1", "26", 3⟩, ⟨"§ 18, stk. 1", "26", 4⟩, ⟨"§ 18, stk. 2", "5", 0⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 2", "19", 0⟩, ⟨"§ 23, stk. 1", "13", 0⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 2", "12", 1⟩, ⟨"§ 23, stk. 2", "18", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "18", 0⟩, ⟨"§ 24, stk. 1", "19", 0⟩, ⟨"§ 24, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "29", 2⟩, ⟨"§ 24, stk. 1", "11", 0⟩, ⟨"§ 24, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 4", "26", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 1", "§ 48", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160156705
