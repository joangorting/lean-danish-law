import DkLaw.Basic

namespace DkLaw.D.B20040085505
open DkLaw

def law : Law :=
  ⟨"B20040085505", "/eli/lta/2004/855", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 1", "2", 5⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 4", "11", 0⟩, ⟨"§ 2, stk. 4", "12", 1⟩, ⟨"§ 2, stk. 4", "13", 0⟩, ⟨"§ 2, stk. 4", "14", 0⟩, ⟨"§ 2, stk. 4", "15", 0⟩, ⟨"§ 2, stk. 4", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 4", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 11", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 12", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 13", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 14", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 15", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040085505
