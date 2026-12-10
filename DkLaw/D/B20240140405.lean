import DkLaw.Basic

namespace DkLaw.D.B20240140405
open DkLaw

def law : Law :=
  ⟨"B20240140405", "/eli/lta/2024/1404", "BEKH",
   "Bekendtgørelse om grænseoverskridende coassurancevirksomhed inden for Den Europæiske Union eller lande, som Unionen har indgået aftale med på det finansielle område", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "50", 1⟩, ⟨"§ 1, stk. 2", "52", 1⟩, ⟨"§ 1, stk. 2", "52", 2⟩, ⟨"§ 1, stk. 2", "53", 1⟩, ⟨"§ 1, stk. 2", "54", 0⟩, ⟨"§ 1, stk. 2", "61", 0⟩, ⟨"§ 1, stk. 2", "62", 0⟩, ⟨"§ 1, stk. 2", "63", 1⟩, ⟨"§ 1, stk. 2", "63", 2⟩, ⟨"§ 1, stk. 2", "63", 3⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 50", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 52", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 52", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 53", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 54", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 61", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 62", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 63", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 63", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 63", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240140405
