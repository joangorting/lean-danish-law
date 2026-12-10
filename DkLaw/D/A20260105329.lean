import DkLaw.Basic

namespace DkLaw.D.A20260105329
open DkLaw

def law : Law :=
  ⟨"A20260105329", "/eli/lta/2026/1053", "LBKH",
   "Bekendtgørelse af lov om assisteret reproduktion i forbindelse med behandling, diagnostik og forskning m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"repealed", 0, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "18 a" ⟨"active", 1, []⟩ .leaf) "19" ⟨"repealed", 0, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 5, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"repealed", 0, []⟩ .leaf) "30" ⟨"active", 5, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "5 a" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "6 a" ⟨"active", 5, []⟩ .leaf)) "6 b" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "18", 0⟩, ⟨"§ 1 a, stk. 1", "7", 1⟩, ⟨"§ 1 a, stk. 1", "7", 3⟩, ⟨"§ 1 a, stk. 2", "15", 1⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 3", "23", 3⟩, ⟨"§ 18 a", "23", 3⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 23, stk. 5", "23", 3⟩, ⟨"§ 24, stk. 2", "23", 3⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 2", "25", 0⟩, ⟨"§ 29, stk. 1", "2", 0⟩, ⟨"§ 29, stk. 1", "6", 0⟩, ⟨"§ 29, stk. 1", "7", 0⟩, ⟨"§ 29, stk. 1", "13", 0⟩, ⟨"§ 29, stk. 1", "15", 0⟩, ⟨"§ 29, stk. 1", "18", 0⟩, ⟨"§ 29, stk. 1", "18 a", 0⟩, ⟨"§ 29, stk. 1", "21", 1⟩, ⟨"§ 29, stk. 1", "22", 0⟩, ⟨"§ 29, stk. 1", "28", 0⟩, ⟨"§ 29, stk. 2", "12", 0⟩, ⟨"§ 30, stk. 1", "6", 0⟩, ⟨"§ 30, stk. 1", "15", 0⟩, ⟨"§ 30, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 30, stk. 1", "§ 16", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260105329
