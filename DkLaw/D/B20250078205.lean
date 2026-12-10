import DkLaw.Basic

namespace DkLaw.D.B20250078205
open DkLaw

def law : Law :=
  ⟨"B20250078205", "/eli/lta/2025/782", "BEKH",
   "Bekendtgørelse om indbetaling af bidrag til den obligatoriske pensionsordning for modtagere af kontanthjælp og andre ydelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "79", 0⟩, ⟨"§ 2, stk. 1", "80", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "17", 0⟩, ⟨"§ 4, stk. 1", "20", 0⟩, ⟨"§ 4, stk. 1", "27 a", 0⟩, ⟨"§ 4, stk. 1", "68", 0⟩, ⟨"§ 4, stk. 1", "69 j", 0⟩, ⟨"§ 4, stk. 1", "71", 1⟩, ⟨"§ 4, stk. 1", "71", 2⟩, ⟨"§ 4, stk. 1", "71", 3⟩, ⟨"§ 4, stk. 1", "71", 4⟩, ⟨"§ 4, stk. 1", "74 a", 2⟩, ⟨"§ 4, stk. 1", "74 a", 3⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 79", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 80", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 17", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 27 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 68", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 69 j", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 71", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 71", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 71", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 71", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 74 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 74 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250078205
