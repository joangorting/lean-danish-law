import DkLaw.Basic

namespace DkLaw.D.B20260016105
open DkLaw

def law : Law :=
  ⟨"B20260016105", "/eli/lta/2026/161", "BEKH",
   "Bekendtgørelse for Grønland om omsætning af løbende erstatning til kapitalbeløb i sager om arbejdsskader", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 9", "33", 0⟩, ⟨"§ 9", "37", 0⟩, ⟨"§ 10, stk. 1", "37", 2⟩, ⟨"§ 10, stk. 1", "41", 2⟩, ⟨"§ 12", "37", 4⟩, ⟨"§ 12", "41", 4⟩, ⟨"§ 13, stk. 2", "2", 0⟩, ⟨"§ 13, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 33", "missing_para"⟩, ⟨"§ 9", "§ 37", "missing_para"⟩, ⟨"§ 10, stk. 1", "§ 37", "missing_para"⟩, ⟨"§ 10, stk. 1", "§ 41", "missing_para"⟩, ⟨"§ 12", "§ 37", "missing_para"⟩, ⟨"§ 12", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260016105
