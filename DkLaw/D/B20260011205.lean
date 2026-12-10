import DkLaw.Basic

namespace DkLaw.D.B20260011205
open DkLaw

def law : Law :=
  ⟨"B20260011205", "/eli/lta/2026/112", "BEKH",
   "Bekendtgørelse om forsøg på beskæftigelsesområdet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 12, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 9", "27", 0⟩, ⟨"§ 2, stk. 9", "30", 0⟩, ⟨"§ 2, stk. 9", "31", 0⟩, ⟨"§ 2, stk. 9", "33", 0⟩, ⟨"§ 2, stk. 9", "91", 1⟩, ⟨"§ 2, stk. 9", "91", 2⟩, ⟨"§ 2, stk. 9", "105", 1⟩, ⟨"§ 2, stk. 9", "105", 2⟩, ⟨"§ 2, stk. 9", "105", 3⟩, ⟨"§ 2, stk. 9", "116", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 9", "§ 27", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 30", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 31", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 33", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 91", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 91", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 105", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 105", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 105", "missing_para"⟩, ⟨"§ 2, stk. 9", "§ 116", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260011205
