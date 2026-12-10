import DkLaw.Basic

namespace DkLaw.D.B20250076105
open DkLaw

def law : Law :=
  ⟨"B20250076105", "/eli/lta/2025/761", "BEKH",
   "Bekendtgørelse om indbetaling af ATP-bidrag for modtagere af kontanthjælp og andre ydelser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "16", 1⟩, ⟨"§ 2, stk. 3", "10 f", 0⟩, ⟨"§ 2, stk. 3", "10 h", 0⟩, ⟨"§ 2, stk. 3", "10 j", 0⟩, ⟨"§ 2, stk. 3", "26", 2⟩, ⟨"§ 2, stk. 3", "30", 0⟩, ⟨"§ 2, stk. 3", "33", 0⟩, ⟨"§ 2, stk. 3", "36", 0⟩, ⟨"§ 2, stk. 3", "40 a", 0⟩, ⟨"§ 2, stk. 3", "42", 0⟩, ⟨"§ 2, stk. 3", "43", 0⟩, ⟨"§ 2, stk. 5", "73 f", 0⟩, ⟨"§ 2, stk. 5", "73 g", 0⟩, ⟨"§ 2, stk. 5", "68 a", 0⟩, ⟨"§ 2, stk. 5", "69 j", 5⟩, ⟨"§ 2, stk. 5", "69 j", 9⟩, ⟨"§ 2, stk. 5", "74 d", 2⟩, ⟨"§ 2, stk. 5", "74 d", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 16", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 10 f", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 10 h", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 10 j", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 26", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 30", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 33", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 36", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 40 a", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 42", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 43", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 73 f", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 73 g", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 68 a", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 69 j", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 69 j", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 74 d", "missing_para"⟩, ⟨"§ 2, stk. 5", "§ 74 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250076105
