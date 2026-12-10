import DkLaw.Basic

namespace DkLaw.D.B20040091005
open DkLaw

def law : Law :=
  ⟨"B20040091005", "/eli/lta/2004/910", "BEKH",
   "Bekendtgørelse om forskudsregistrering og beregning af indeholdelsesprocent for 2005", "",
   (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 1", "missing_para"⟩, ⟨"§ 3", "§ 1", "missing_para"⟩, ⟨"§ 4", "§ 1", "missing_para"⟩, ⟨"§ 5", "§ 1", "missing_para"⟩, ⟨"§ 6", "§ 1", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040091005
